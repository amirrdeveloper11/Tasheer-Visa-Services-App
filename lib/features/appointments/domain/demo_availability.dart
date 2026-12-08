import 'booking.dart';

DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// Synthetic, deterministic availability. NOT Tasheer's real schedule.
class DemoAvailability {
  const DemoAvailability({
    this.slotTimes = const ['09:00', '09:30', '10:00', '10:30', '11:00'],
    this.capacity = 3,
    this.horizonDays = 30,
  });

  final List<String> slotTimes;
  final int capacity;
  final int horizonDays;

  int _dayNumber(DateTime d) => DateTime.utc(d.year, d.month, d.day)
      .difference(DateTime.utc(2026))
      .inDays;

  /// Dates in the next [horizonDays] days, minus synthetic closed days.
  bool isDateOpen(DateTime date, DateTime today) {
    final days = dateOnly(date).difference(dateOnly(today)).inDays;
    if (days < 1 || days > horizonDays) return false;
    return _dayNumber(date) % 7 != 3;
  }

  int _baseBooked(DateTime date, String slot) {
    final i = slotTimes.indexOf(slot);
    if (i < 0) return capacity;
    return (_dayNumber(date) * 5 + i * 3) % (capacity + 1);
  }

  int seatsLeft(DateTime date, String slot, List<Booking> bookings) {
    final day = dateOnly(date);
    final local = bookings
        .where((b) =>
            b.status.holdsSlot && dateOnly(b.date) == day && b.slot == slot)
        .length;
    final left = capacity - _baseBooked(day, slot) - local;
    return left < 0 ? 0 : left;
  }

  bool hasSeats(DateTime date, DateTime today, List<Booking> bookings) =>
      isDateOpen(date, today) &&
      slotTimes.any((s) => seatsLeft(date, s, bookings) > 0);

  DateTime? firstBookableDate(DateTime today, List<Booking> bookings) {
    for (var i = 1; i <= horizonDays; i++) {
      final d = dateOnly(today).add(Duration(days: i));
      if (hasSeats(d, today, bookings)) return d;
    }
    return null;
  }
}
