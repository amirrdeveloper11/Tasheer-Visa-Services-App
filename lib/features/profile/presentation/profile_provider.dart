import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Sample user only. Never real personal data.
class UserProfile {
  const UserProfile(
      {required this.name, required this.email, required this.phone});

  static const UserProfile demo = UserProfile(
    name: 'Demo User',
    email: 'demo.user@example.com',
    phone: '+000 000 0000',
  );

  final String name;
  final String email;
  final String phone;

  Map<String, dynamic> toJson() =>
      {'name': name, 'email': email, 'phone': phone};

  factory UserProfile.fromJson(Map<String, dynamic> j) => UserProfile(
        name: j['name'] as String,
        email: j['email'] as String,
        phone: j['phone'] as String,
      );
}

class ProfileProvider extends ChangeNotifier {
  ProfileProvider(this._prefs) {
    try {
      final raw = _prefs.getString(_key);
      if (raw != null) {
        _profile =
            UserProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
      }
    } on Object {
      _profile = UserProfile.demo;
    }
  }

  static const _key = 'profile.v1';

  final SharedPreferences _prefs;
  UserProfile _profile = UserProfile.demo;

  UserProfile get profile => _profile;

  Future<void> update(UserProfile value) async {
    _profile = value;
    notifyListeners();
    await _prefs.setString(_key, jsonEncode(value.toJson()));
  }

  Future<void> resetToDefaults() async {
    _profile = UserProfile.demo;
    await _prefs.remove(_key);
    notifyListeners();
  }
}
