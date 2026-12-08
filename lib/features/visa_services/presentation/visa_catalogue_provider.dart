import 'package:flutter/foundation.dart';

import '../domain/visa_catalogue_repository.dart';
import '../domain/visa_category.dart';

class VisaCatalogueProvider extends ChangeNotifier {
  VisaCatalogueProvider(this._repository)
      : _groups = List.unmodifiable(_repository.getGroups());

  final VisaCatalogueRepository _repository;
  final List<VisaCategoryGroup> _groups;

  String _query = '';

  List<VisaCategoryGroup> get groups => _groups;

  String get query => _query;

  void setQuery(String value) {
    if (value == _query) return;
    _query = value;
    notifyListeners();
  }

  /// Groups narrowed to options matching the search text (either language).
  List<VisaCategoryGroup> filtered() {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return _groups;
    final result = <VisaCategoryGroup>[];
    for (final g in _groups) {
      final options = g.options
          .where(
              (o) => o.nameEn.toLowerCase().contains(q) || o.nameAr.contains(q))
          .toList();
      if (options.isNotEmpty) {
        result.add(VisaCategoryGroup(
          id: g.id,
          nameEn: g.nameEn,
          nameAr: g.nameAr,
          options: options,
          source: g.source,
        ));
      }
    }
    return result;
  }

  VisaCategoryGroup? groupOfOption(String optionId) {
    for (final g in _groups) {
      if (g.options.any((o) => o.id == optionId)) return g;
    }
    return null;
  }

  VisaOption? optionById(String id) {
    for (final group in _groups) {
      for (final option in group.options) {
        if (option.id == id) return option;
      }
    }
    return null;
  }

  int get optionCount => _repository
      .getGroups()
      .fold(0, (total, group) => total + group.options.length);
}
