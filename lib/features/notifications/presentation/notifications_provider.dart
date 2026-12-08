import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/domain/localized_text.dart';
import '../../appointments/domain/booking_event.dart';
import '../data/notifications_seed.dart';
import '../domain/app_notification.dart';

class NotificationsProvider extends ChangeNotifier {
  NotificationsProvider(this._prefs, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now {
    _load();
  }

  static const _generatedKey = 'notifications.generated';
  static const _readKey = 'notifications.read';

  final SharedPreferences _prefs;
  final DateTime Function() _clock;
  List<AppNotification> _generated = [];
  Set<String> _read = {};

  void _load() {
    _read = (_prefs.getStringList(_readKey) ?? const <String>[]).toSet();
    try {
      final raw = _prefs.getString(_generatedKey);
      _generated = raw == null
          ? []
          : (jsonDecode(raw) as List)
              .map((e) => AppNotification.fromJson(e as Map<String, dynamic>))
              .toList();
    } on Object {
      _generated = [];
    }
  }

  List<AppNotification> get items => [...seedNotifications(), ..._generated]
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  bool isRead(String id) => _read.contains(id);

  int get unreadCount => items.where((n) => !_read.contains(n.id)).length;

  Future<void> markRead(String id) async {
    if (!_read.add(id)) return;
    notifyListeners();
    await _prefs.setStringList(_readKey, _read.toList());
  }

  Future<void> markAllRead() async {
    _read = items.map((n) => n.id).toSet();
    notifyListeners();
    await _prefs.setStringList(_readKey, _read.toList());
  }

  Future<void> onBookingEvent(BookingEvent event) async {
    final ref = event.reference;
    final (title, body) = switch (event.type) {
      BookingEventType.confirmed => (
          const LocalizedText(
              'Demo booking confirmed', 'تم تأكيد الحجز التجريبي'),
          LocalizedText('Reference $ref (local demo only).',
              'المرجع $ref (محلي وتجريبي فقط).'),
        ),
      BookingEventType.cancelled => (
          const LocalizedText(
              'Demo booking cancelled', 'تم إلغاء الحجز التجريبي'),
          LocalizedText(
              'Reference $ref was cancelled.', 'تم إلغاء المرجع $ref.'),
        ),
      BookingEventType.rescheduled => (
          const LocalizedText(
              'Demo booking rescheduled', 'تمت إعادة جدولة الحجز التجريبي'),
          LocalizedText(
              'Reference $ref has a new date.', 'المرجع $ref له موعد جديد.'),
        ),
    };
    final now = _clock();
    _generated = [
      AppNotification(
        id: 'gen_${now.microsecondsSinceEpoch}',
        type: NotificationType.booking,
        title: title,
        body: body,
        createdAt: now,
      ),
      ..._generated,
    ];
    notifyListeners();
    await _prefs.setString(
        _generatedKey, jsonEncode(_generated.map((n) => n.toJson()).toList()));
  }

  Future<void> resetToDefaults() async {
    _generated = [];
    _read = {};
    await _prefs.remove(_generatedKey);
    await _prefs.remove(_readKey);
    notifyListeners();
  }
}
