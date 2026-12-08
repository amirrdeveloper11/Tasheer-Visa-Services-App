import '../../../core/domain/localized_text.dart';
import '../../../core/domain/source_reference.dart';

/// A service Tasheer describes company-wide. Damascus availability is unknown;
/// [demoFee] is in DEMO UNITS only (never a real price).
class AdditionalService {
  const AdditionalService({
    required this.id,
    required this.name,
    required this.demoFee,
    required this.source,
  });

  final String id;
  final LocalizedText name;
  final int demoFee;
  final SourceReference source;
}
