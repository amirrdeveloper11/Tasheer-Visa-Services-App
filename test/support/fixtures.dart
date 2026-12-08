import 'package:tasheer/features/additional_services/data/additional_services_local_data_source.dart';
import 'package:tasheer/features/appointments/domain/applicant.dart';
import 'package:tasheer/features/appointments/domain/booking.dart';
import 'package:tasheer/features/appointments/domain/booking_enums.dart';
import 'package:tasheer/features/appointments/domain/booking_event.dart';
import 'package:tasheer/features/appointments/domain/bookings_repository.dart';
import 'package:tasheer/features/appointments/domain/fee_calculator.dart';
import 'package:tasheer/features/appointments/presentation/booking_provider.dart';

final DateTime fixedNow = DateTime(2025, 1, 1);

final Applicant validPrimary = Applicant(
  fullName: 'Test Person',
  nationality: 'Testland',
  dateOfBirth: DateTime(1990, 1, 1),
  gender: Gender.male,
  maritalStatus: MaritalStatus.single,
  occupation: 'Engineer',
  mobile: '+10000000000',
  email: 'test@example.com',
  address: 'Test Street 1',
  passportNumber: 'P1234567',
  passportType: PassportType.ordinary,
  passportIssueDate: DateTime(2020, 1, 1),
  passportExpiryDate: DateTime(2030, 1, 1),
  passportAuthority: 'Test Authority',
);

class FakeBookingsRepository implements BookingsRepository {
  List<Booking> stored = [];
  int counter = 0;

  @override
  List<Booking> loadAll() => List.of(stored);

  @override
  Future<void> saveAll(List<Booking> bookings) async =>
      stored = List.of(bookings);

  @override
  Future<int> nextSequence() async => ++counter;

  @override
  Future<void> clear() async {
    stored = [];
    counter = 0;
  }
}

BookingProvider newBookingProvider(
  FakeBookingsRepository repo, {
  List<BookingEvent>? events,
}) =>
    BookingProvider(
      repository: repo,
      fees: FeeCalculator(
          const AdditionalServicesLocalDataSource().getServices()),
      clock: () => fixedNow,
      onEvent: events?.add,
    );

/// Drives the wizard from step 0 to the review step with valid data.
void fillWizardToReview(BookingProvider p, {String serviceId = 'tourism'}) {
  p.start();
  p.update((d) => d.serviceOptionId = serviceId);
  p.next();
  p.update((d) => d.centerId = 'tasheer_damascus_demo');
  p.next();
  if (serviceId == 'personal_visit') {
    p.editSponsor((s) => s.copyWith(name: 'Sponsor', idNumber: '1234567890'));
  }
  p.next();
  p.editPrimary((_) => validPrimary);
  p.next();
  p.next();
  p.next();
  final date = p.draft.date!;
  final slot =
      p.availability.slotTimes.firstWhere((s) => p.seatsLeft(date, s) > 0);
  p.update((d) => d.slot = slot);
  p.next();
  p.next();
  p.next();
  p.update((d) => d.termsAccepted = true);
}
