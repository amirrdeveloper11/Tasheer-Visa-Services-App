import '../../../core/domain/localized_text.dart';

enum CollectionStatus { notReady, ready, collected }

class PassportRecord {
  const PassportRecord({
    required this.applicationReference,
    required this.baseStatus,
    required this.centerId,
    required this.instructions,
    this.collectionDate,
  });

  final String applicationReference;
  final CollectionStatus baseStatus;
  final String centerId;
  final LocalizedText instructions;
  final DateTime? collectionDate;
}
