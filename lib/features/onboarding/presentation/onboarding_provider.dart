import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Tracks whether onboarding has been completed (persisted locally).
class OnboardingProvider extends ChangeNotifier {
  OnboardingProvider(this._prefs) : _completed = _prefs.getBool(_key) ?? false;

  static const _key = 'onboarding.completed';

  final SharedPreferences _prefs;
  bool _completed;

  bool get completed => _completed;

  Future<void> complete() async {
    if (_completed) return;
    _completed = true;
    notifyListeners();
    await _prefs.setBool(_key, true);
  }

  Future<void> reset() async {
    _completed = false;
    notifyListeners();
    await _prefs.remove(_key);
  }
}
