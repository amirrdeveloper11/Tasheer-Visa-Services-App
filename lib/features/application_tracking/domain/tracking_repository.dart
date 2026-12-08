import 'tracking_record.dart';

abstract interface class TrackingRepository {
  List<TrackingRecord> getRecords();
}
