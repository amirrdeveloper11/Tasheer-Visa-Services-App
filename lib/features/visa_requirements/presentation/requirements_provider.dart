import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/requirement_set.dart';
import '../domain/requirements_repository.dart';

/// Requirement sets plus the locally persisted "prepared" checklist.
class RequirementsProvider extends ChangeNotifier {
  RequirementsProvider(RequirementsRepository repository, this._prefs)
      : _sets = List.unmodifiable(repository.getSets()),
        _prepared = (_prefs.getStringList(_key) ?? const <String>[]).toSet();

  static const _key = 'requirements.prepared';

  final SharedPreferences _prefs;
  final List<RequirementSet> _sets;
  final Set<String> _prepared;

  List<RequirementSet> get sets => _sets;

  RequirementSet? byId(String id) {
    for (final set in _sets) {
      if (set.id == id) return set;
    }
    return null;
  }

  bool isPrepared(String itemId) => _prepared.contains(itemId);

  int preparedCount(RequirementSet set) =>
      set.items.where((item) => _prepared.contains(item.id)).length;

  double progress(RequirementSet set) =>
      set.items.isEmpty ? 0 : preparedCount(set) / set.items.length;

  Future<void> resetToDefaults() async {
    _prepared.clear();
    notifyListeners();
  }

  Future<void> setPrepared(String itemId, bool value) async {
    final changed = value ? _prepared.add(itemId) : _prepared.remove(itemId);
    if (!changed) return;
    notifyListeners();
    await _prefs.setStringList(_key, _prepared.toList());
  }
}
