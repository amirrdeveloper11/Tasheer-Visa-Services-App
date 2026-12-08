import 'booking.dart';

abstract interface class BookingsRepository {
  List<Booking> loadAll();
  Future<void> saveAll(List<Booking> bookings);

  /// Next number for references like TSH-DEMO-2026-000001.
  Future<int> nextSequence();

  Future<void> clear();
}
