import '../../../core/domain/localized_text.dart';

/// Prototype statuses — NOT official Tasheer or government status codes.
enum TrackingStatus {
  submitted,
  underReview,
  infoRequired,
  approved,
  readyForCollection
}

class TrackingEvent {
  const TrackingEvent(this.status, this.at, this.note);

  final TrackingStatus status;
  final DateTime at;
  final LocalizedText note;
}

class TrackingRecord {
  const TrackingRecord({
    required this.reference,
    required this.service,
    required this.status,
    required this.submittedAt,
    required this.lastUpdate,
    required this.instructions,
    required this.timeline,
  });

  final String reference;
  final LocalizedText service;
  final TrackingStatus status;
  final DateTime submittedAt;
  final DateTime lastUpdate;
  final LocalizedText instructions;
  final List<TrackingEvent> timeline;
}
