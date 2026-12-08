import 'package:flutter/foundation.dart';

import '../domain/centers_repository.dart';
import '../domain/visa_center.dart';

class CentersProvider extends ChangeNotifier {
  CentersProvider(CentersRepository repository)
      : _centers = List.unmodifiable(repository.getCenters());

  final List<VisaCenter> _centers;
  String _query = '';

  String get query => _query;

  List<VisaCenter> get all => _centers;

  void setQuery(String value) {
    if (value == _query) return;
    _query = value;
    notifyListeners();
  }

  List<VisaCenter> filtered(String languageCode) =>
      _centers.where((c) => c.matches(_query, languageCode)).toList();

  VisaCenter? byId(String id) {
    for (final center in _centers) {
      if (center.id == id) return center;
    }
    return null;
  }
}
