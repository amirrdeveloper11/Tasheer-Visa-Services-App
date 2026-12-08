import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/booking.dart';
import '../domain/bookings_repository.dart';

class BookingsLocalRepository implements BookingsRepository {
  const BookingsLocalRepository(this._prefs);

  static const _bookingsKey = 'bookings.v1';
  static const _counterKey = 'bookings.counter';

  final SharedPreferences _prefs;

  @override
  List<Booking> loadAll() {
    final raw = _prefs.getString(_bookingsKey);
    if (raw == null) return [];
    try {
      return (jsonDecode(raw) as List)
          .map((e) => Booking.fromJson(e as Map<String, dynamic>))
          .toList();
    } on Object {
      return [];
    }
  }

  @override
  Future<void> saveAll(List<Booking> bookings) => _prefs.setString(
        _bookingsKey,
        jsonEncode(bookings.map((b) => b.toJson()).toList()),
      );

  @override
  Future<void> clear() async {
    await _prefs.remove(_bookingsKey);
    await _prefs.remove(_counterKey);
  }

  @override
  Future<int> nextSequence() async {
    final next = (_prefs.getInt(_counterKey) ?? 0) + 1;
    await _prefs.setInt(_counterKey, next);
    return next;
  }
}
