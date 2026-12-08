import 'package:flutter_test/flutter_test.dart';
import 'package:tasheer/features/additional_services/data/additional_services_local_data_source.dart';
import 'package:tasheer/features/appointments/domain/demo_availability.dart';
import 'package:tasheer/features/appointments/domain/fee_calculator.dart';

void main() {
  const availability = DemoAvailability();
  final today = DateTime(2026, 11, 8);

  test('dates outside the 30-day window are closed', () {
    expect(availability.isDateOpen(today, today), isFalse);
    expect(availability.isDateOpen(today.add(const Duration(days: 31)), today),
        isFalse);
  });

  test('availability is deterministic and never exceeds capacity', () {
    for (var i = 1; i <= 30; i++) {
      final d = today.add(Duration(days: i));
      for (final s in availability.slotTimes) {
        final a = availability.seatsLeft(d, s, const []);
        expect(a, availability.seatsLeft(d, s, const []));
        expect(a, inInclusiveRange(0, availability.capacity));
      }
    }
  });

  test('a first bookable date exists', () {
    expect(availability.firstBookableDate(today, const []), isNotNull);
  });

  test('fee calculator sums applicants and extras in demo units', () {
    final calc =
        FeeCalculator(const AdditionalServicesLocalDataSource().getServices());
    final fee =
        calc.calculate(applicantCount: 2, extraIds: ['sms', 'photography']);
    expect(fee.total, 2 * 100 + 20 + 2 + 5);
    expect(fee.lines, hasLength(4));
  });
}
