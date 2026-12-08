import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Simulated payment state per booking reference. No payment is processed.
class FeesProvider extends ChangeNotifier {
  FeesProvider(this._prefs)
      : _paid = (_prefs.getStringList(_key) ?? const <String>[]).toSet();

  static const _key = 'fees.paid';

  final SharedPreferences _prefs;
  Set<String> _paid;

  bool isPaid(String reference) => _paid.contains(reference);

  Future<void> simulatePayment(String reference) async {
    if (!_paid.add(reference)) return;
    notifyListeners();
    await _prefs.setStringList(_key, _paid.toList());
  }

  Future<void> resetToDefaults() async {
    _paid = {};
    await _prefs.remove(_key);
    notifyListeners();
  }
}
