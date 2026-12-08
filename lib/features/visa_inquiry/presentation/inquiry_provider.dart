import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/inquiry.dart';

class InquiryProvider extends ChangeNotifier {
  InquiryProvider(this._prefs, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now {
    try {
      final raw = _prefs.getString(_key);
      if (raw != null) {
        _inquiries = (jsonDecode(raw) as List)
            .map((e) => Inquiry.fromJson(e as Map<String, dynamic>))
            .toList();
      }
    } on Object {
      _inquiries = [];
    }
  }

  static const _key = 'inquiries.v1';
  static const _counterKey = 'inquiries.counter';

  final SharedPreferences _prefs;
  final DateTime Function() _clock;
  List<Inquiry> _inquiries = [];

  List<Inquiry> get inquiries => List.unmodifiable(_inquiries);

  /// Stores locally and returns the simulated confirmation.
  Future<Inquiry> submit({
    required InquiryCategory category,
    required String name,
    required String email,
    required String message,
    String? applicationReference,
  }) async {
    final now = _clock();
    final seq = (_prefs.getInt(_counterKey) ?? 0) + 1;
    await _prefs.setInt(_counterKey, seq);
    final inquiry = Inquiry(
      reference: 'INQ-DEMO-${now.year}-${seq.toString().padLeft(6, '0')}',
      category: category,
      name: name.trim(),
      email: email.trim(),
      message: message.trim(),
      createdAt: now,
      applicationReference: (applicationReference?.trim().isEmpty ?? true)
          ? null
          : applicationReference!.trim(),
    );
    _inquiries = [inquiry, ..._inquiries];
    await _prefs.setString(
        _key, jsonEncode(_inquiries.map((i) => i.toJson()).toList()));
    notifyListeners();
    return inquiry;
  }

  Future<void> resetToDefaults() async {
    _inquiries = [];
    await _prefs.remove(_key);
    await _prefs.remove(_counterKey);
    notifyListeners();
  }
}
