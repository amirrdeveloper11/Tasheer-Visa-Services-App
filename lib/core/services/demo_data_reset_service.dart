import 'package:shared_preferences/shared_preferences.dart';

/// Clears every locally stored demo value, then resets in-memory providers.
class DemoDataResetService {
  const DemoDataResetService(this._prefs, this._resetters);

  final SharedPreferences _prefs;
  final List<Future<void> Function()> _resetters;

  Future<void> resetAll() async {
    await _prefs.clear();
    for (final reset in _resetters) {
      await reset();
    }
  }
}
