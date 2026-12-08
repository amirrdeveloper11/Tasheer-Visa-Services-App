import 'package:flutter_test/flutter_test.dart';
import 'package:tasheer/features/appointments/domain/booking_enums.dart';
import 'package:tasheer/features/appointments/domain/booking_event.dart';
import 'package:tasheer/features/appointments/presentation/booking_provider.dart';

import 'support/fixtures.dart';

void main() {
  late FakeBookingsRepository repo;
  late List<BookingEvent> events;
  late BookingProvider p;

  setUp(() {
    repo = FakeBookingsRepository();
    events = [];
    p = newBookingProvider(repo, events: events);
  });

  test('cannot advance past an invalid step', () {
    p.start();
    p.next();
    expect(p.step, 0);
    p.update((d) => d.serviceOptionId = 'tourism');
    p.next();
    expect(p.step, 1);
    p.next();
    expect(p.step, 1);
  });

  test('personal visit requires sponsor name and ID', () {
    p.start();
    p.update((d) => d.serviceOptionId = 'personal_visit');
    expect(p.isStepValid(2), isFalse);
    p.editSponsor((s) => s.copyWith(name: 'S', idNumber: 'abc'));
    expect(p.isStepValid(2), isFalse);
    p.editSponsor((s) => s.copyWith(idNumber: '1234567890'));
    expect(p.isStepValid(2), isTrue);
  });

  test('draft is preserved when navigating back', () {
    p.start();
    p.update((d) => d.serviceOptionId = 'tourism');
    p.next();
    p.update((d) => d.centerId = 'tasheer_damascus_demo');
    p.back();
    expect(p.step, 0);
    expect(p.draft.serviceOptionId, 'tourism');
    expect(p.draft.centerId, 'tasheer_damascus_demo');
  });

  test('family members are validated independently', () {
    p.start();
    p.addFamilyMember(validPrimary.copyWith(passportNumber: 'x'));
    expect(p.isStepValid(5), isFalse);
    p.updateFamilyMember(0, validPrimary);
    expect(p.isStepValid(5), isTrue);
    expect(p.draft.applicantCount, 2);
  });

  test('full flow confirms, saves, numbers and notifies', () async {
    fillWizardToReview(p);
    expect(p.step, BookingProvider.reviewStep);
    final booking = await p.confirm();
    expect(booking.reference, 'TSH-DEMO-2026-000001');
    expect(p.step, BookingProvider.confirmationStep);
    expect(repo.stored, hasLength(1));
    expect(p.bookings.single.status, BookingStatus.confirmed);
    expect(events.single.type, BookingEventType.confirmed);

    fillWizardToReview(p);
    final second = await p.confirm();
    expect(second.reference, 'TSH-DEMO-2026-000002');
  });

  test('terms must be accepted before confirming', () async {
    fillWizardToReview(p);
    p.update((d) => d.termsAccepted = false);
    expect(p.canContinue, isFalse);
    expect(p.confirm, throwsStateError);
  });

  test('capacity is enforced', () async {
    fillWizardToReview(p);
    final date = p.draft.date!;
    final slot = p.draft.slot!;
    final seats = p.seatsLeft(date, slot);
    for (var i = 0; i < seats; i++) {
      fillWizardToReview(p);
      p.update((d) {
        d.date = date;
        d.slot = slot;
      });
      await p.confirm();
    }
    fillWizardToReview(p);
    p.update((d) {
      d.date = date;
      d.slot = slot;
    });
    expect(p.seatsLeft(date, slot), 0);
    expect(p.confirm, throwsA(isA<SlotUnavailableException>()));
  });

  test('cancel and reschedule update state and history', () async {
    fillWizardToReview(p);
    final b = await p.confirm();
    expect(p.upcoming, hasLength(1));

    final newDate = p.availability
        .firstBookableDate(p.today.add(const Duration(days: 2)), p.bookings)!;
    final slot =
        p.availability.slotTimes.firstWhere((s) => p.seatsLeft(newDate, s) > 0);
    await p.reschedule(b.reference, newDate, slot);
    final moved = p.byReference(b.reference)!;
    expect(moved.status, BookingStatus.rescheduled);
    expect(moved.history, hasLength(2));
    expect(events.last.type, BookingEventType.rescheduled);

    await p.cancel(b.reference);
    expect(p.byReference(b.reference)!.status, BookingStatus.cancelled);
    expect(p.upcoming, isEmpty);
    expect(p.previous, hasLength(1));
    expect(events.last.type, BookingEventType.cancelled);
  });

  test('resetToDefaults clears bookings and counter', () async {
    fillWizardToReview(p);
    await p.confirm();
    await p.resetToDefaults();
    expect(p.bookings, isEmpty);
    expect(repo.counter, 0);
  });
}
