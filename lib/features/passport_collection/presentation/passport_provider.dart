import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/passport_seed.dart';
import '../domain/passport_record.dart';

class PassportProvider extends ChangeNotifier {
  PassportProvider(this._prefs)
      : _collected = (_prefs.getStringList(_key) ?? const <String>[]).toSet();

  static const _key = 'passport.collected';

  final SharedPreferences _prefs;
  Set<String> _collected;

  List<PassportRecord> get records => seedPassportRecords();

  CollectionStatus statusOf(PassportRecord r) =>
      _collected.contains(r.applicationReference)
          ? CollectionStatus.collected
          : r.baseStatus;

  Future<void> markCollected(String reference) async {
    if (!_collected.add(reference)) return;
    notifyListeners();
    await _prefs.setStringList(_key, _collected.toList());
  }

  Future<void> resetToDefaults() async {
    _collected = {};
    await _prefs.remove(_key);
    notifyListeners();
  }
}
