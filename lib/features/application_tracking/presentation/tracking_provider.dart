import 'package:flutter/foundation.dart';

import '../domain/tracking_record.dart';
import '../domain/tracking_repository.dart';

class TrackingProvider extends ChangeNotifier {
  TrackingProvider(this._repository);

  final TrackingRepository _repository;
  TrackingRecord? _result;
  bool _searched = false;

  TrackingRecord? get result => _result;
  bool get searched => _searched;
  List<TrackingRecord> get samples => _repository.getRecords();

  void search(String query) {
    final q = query.trim().toUpperCase();
    _searched = q.isNotEmpty;
    _result = null;
    for (final r in _repository.getRecords()) {
      if (r.reference == q) _result = r;
    }
    notifyListeners();
  }

  void clear() {
    _searched = false;
    _result = null;
    notifyListeners();
  }
}
