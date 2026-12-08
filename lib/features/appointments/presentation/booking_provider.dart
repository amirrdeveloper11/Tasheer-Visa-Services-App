import 'package:flutter/foundation.dart';

import '../../../core/utils/field_rules.dart';
import '../domain/applicant.dart';
import '../domain/booking.dart';
import '../domain/booking_draft.dart';
import '../domain/booking_enums.dart';
import '../domain/booking_event.dart';
import '../domain/bookings_repository.dart';
import '../domain/demo_availability.dart';
import '../domain/fee_calculator.dart';
import '../domain/sponsor_info.dart';

class SlotUnavailableException implements Exception {
  const SlotUnavailableException();
}

/// Holds the 11-step booking wizard state and the saved demo bookings.
/// Steps (0-based): 0 service, 1 center, 2 sponsor, 3 applicant, 4 passport,
/// 5 family, 6 calendar, 7 category, 8 extras, 9 review, 10 confirmation.
class BookingProvider extends ChangeNotifier {
  BookingProvider({
    required BookingsRepository repository,
    required FeeCalculator fees,
    DemoAvailability availability = const DemoAvailability(),
    DateTime Function()? clock,
    void Function(BookingEvent event)? onEvent,
  })  : _onEvent = onEvent,
        _repository = repository,
        _fees = fees,
        _availability = availability,
        _clock = clock ?? DateTime.now,
        _bookings = repository.loadAll();

  static const int stepCount = 11;
  static const int reviewStep = 9;
  static const int confirmationStep = 10;

  final BookingsRepository _repository;
  final FeeCalculator _fees;
  final DemoAvailability _availability;
  final DateTime Function() _clock;
  final void Function(BookingEvent event)? _onEvent;

  List<Booking> _bookings;
  BookingDraft _draft = BookingDraft();
  int _step = 0;
  Booking? _confirmed;

  int get step => _step;
  BookingDraft get draft => _draft;
  Booking? get confirmed => _confirmed;
  List<Booking> get bookings => List.unmodifiable(_bookings);
  DateTime get today => dateOnly(_clock());
  DemoAvailability get availability => _availability;

  FeeBreakdown get fee => _fees.calculate(
        applicantCount: _draft.applicantCount,
        extraIds: _draft.additionalServiceIds,
      );

  // ---- navigation ----
  void start() {
    _draft = BookingDraft();
    _step = 0;
    _confirmed = null;
    notifyListeners();
  }

  void next() {
    if (_step >= reviewStep || !isStepValid(_step)) return;
    _step++;
    if (_step == 6) {
      _draft.date ??= _availability.firstBookableDate(today, _bookings);
    }
    notifyListeners();
  }

  void back() {
    if (_step == 0 || _step >= confirmationStep) return;
    _step--;
    notifyListeners();
  }

  void goTo(int step) {
    if (step < 0 || step > reviewStep) return;
    _step = step;
    notifyListeners();
  }

  // ---- draft edits ----
  /// Edit without rebuilding (text input).
  void edit(void Function(BookingDraft draft) change) => change(_draft);

  /// Edit and rebuild (selections).
  void update(void Function(BookingDraft draft) change) {
    change(_draft);
    notifyListeners();
  }

  void editPrimary(Applicant Function(Applicant a) f) =>
      _draft.primary = f(_draft.primary);

  void editSponsor(SponsorInfo Function(SponsorInfo s) f) =>
      _draft.sponsor = f(_draft.sponsor);

  void addFamilyMember(Applicant a) => update((d) => d.family.add(a));

  void updateFamilyMember(int index, Applicant a) =>
      update((d) => d.family[index] = a);

  void removeFamilyMember(int index) => update((d) => d.family.removeAt(index));

  // ---- availability ----
  int seatsLeft(DateTime date, String slot) =>
      _availability.seatsLeft(date, slot, _bookings);

  bool isDateSelectable(DateTime date) =>
      _availability.hasSeats(date, today, _bookings);

  // ---- validation ----
  bool isStepValid(int step) {
    final d = _draft;
    switch (step) {
      case 0:
        return d.serviceOptionId != null;
      case 1:
        return d.centerId != null;
      case 2:
        if (!SponsorRules.requiresSponsor(d.serviceOptionId)) {
          return FieldRules.optionalIdNumber(d.sponsor.idNumber) == null;
        }
        return FieldRules.required(d.sponsor.name) == null &&
            FieldRules.idNumber(d.sponsor.idNumber) == null;
      case 3:
        return d.primary.isIdentityValid(today);
      case 4:
        return d.primary.isPassportValid(today);
      case 5:
        return d.family.every((a) => a.isFamilyMemberValid(today));
      case 6:
        final date = d.date;
        final slot = d.slot;
        return date != null &&
            slot != null &&
            _availability.isDateOpen(date, today) &&
            seatsLeft(date, slot) > 0;
      case 7:
      case 8:
        return true;
      case 9:
        return d.termsAccepted;
      default:
        return false;
    }
  }

  bool get canContinue => isStepValid(_step);

  // ---- confirmation ----
  Future<Booking> confirm() async {
    final d = _draft;
    if (d.date == null || d.slot == null) throw StateError('No slot selected');
    final date = dateOnly(d.date!);
    if (!_availability.isDateOpen(date, today) ||
        seatsLeft(date, d.slot!) <= 0) {
      throw const SlotUnavailableException();
    }
    for (var s = 0; s <= reviewStep; s++) {
      if (!isStepValid(s)) throw StateError('Step $s is not valid');
    }

    final now = _clock();
    final sequence = await _repository.nextSequence();
    final reference =
        'TSH-DEMO-${now.year}-${sequence.toString().padLeft(6, '0')}';
    final booking = Booking(
      reference: reference,
      serviceOptionId: d.serviceOptionId!,
      centerId: d.centerId!,
      sponsor: d.sponsor,
      applicants: [d.primary, ...d.family],
      date: date,
      slot: d.slot!,
      category: d.category,
      additionalServiceIds: d.additionalServiceIds.toList(),
      demoTotal: fee.total,
      status: BookingStatus.confirmed,
      history: [StatusEntry(BookingStatus.confirmed, now)],
      createdAt: now,
    );
    _bookings = [booking, ..._bookings];
    await _repository.saveAll(_bookings);
    _confirmed = booking;
    _step = confirmationStep;
    notifyListeners();
    _onEvent?.call(BookingEvent(BookingEventType.confirmed, reference));
    return booking;
  }

  // ---- appointment management ----
  Booking? byReference(String reference) {
    for (final b in _bookings) {
      if (b.reference == reference) return b;
    }
    return null;
  }

  bool isUpcoming(Booking b) =>
      b.status.holdsSlot && !dateOnly(b.date).isBefore(today);

  List<Booking> get upcoming =>
      (_bookings.where(isUpcoming).toList()..sort(_byDateAsc));

  List<Booking> get previous =>
      (_bookings.where((b) => !isUpcoming(b)).toList()..sort(_byDateDesc));

  static int _byDateAsc(Booking a, Booking b) {
    final c = a.date.compareTo(b.date);
    return c != 0 ? c : a.slot.compareTo(b.slot);
  }

  static int _byDateDesc(Booking a, Booking b) => _byDateAsc(b, a);

  FeeBreakdown feeFor(Booking b) => _fees.calculate(
        applicantCount: b.applicants.length,
        extraIds: b.additionalServiceIds,
      );

  Future<void> _replace(Booking updated, BookingEventType type) async {
    _bookings = [
      for (final b in _bookings) b.reference == updated.reference ? updated : b
    ];
    await _repository.saveAll(_bookings);
    notifyListeners();
    _onEvent?.call(BookingEvent(type, updated.reference));
  }

  Future<void> cancel(String reference) async {
    final b = byReference(reference);
    if (b == null || !isUpcoming(b)) return;
    final now = _clock();
    await _replace(
      b.copyWith(
        status: BookingStatus.cancelled,
        history: [...b.history, StatusEntry(BookingStatus.cancelled, now)],
      ),
      BookingEventType.cancelled,
    );
  }

  Future<void> reschedule(String reference, DateTime date, String slot) async {
    final b = byReference(reference);
    if (b == null || !isUpcoming(b)) return;
    final day = dateOnly(date);
    if (!_availability.isDateOpen(day, today) || seatsLeft(day, slot) <= 0) {
      throw const SlotUnavailableException();
    }
    final now = _clock();
    await _replace(
      b.copyWith(
        date: day,
        slot: slot,
        status: BookingStatus.rescheduled,
        history: [...b.history, StatusEntry(BookingStatus.rescheduled, now)],
      ),
      BookingEventType.rescheduled,
    );
  }

  Future<void> resetToDefaults() async {
    await _repository.clear();
    _bookings = [];
    _draft = BookingDraft();
    _step = 0;
    _confirmed = null;
    notifyListeners();
  }
}
