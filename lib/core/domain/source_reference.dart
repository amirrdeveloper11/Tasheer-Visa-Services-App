import '../enums/source_type.dart';
import 'localized_text.dart';

/// Provenance metadata attached to every reusable official data record.
class SourceReference {
  const SourceReference({
    required this.sourceName,
    required this.sourceUrl,
    required this.sourceType,
    required this.scope,
    required this.checkedAt,
    this.limitations,
  });

  final String sourceName;

  /// Documentation/provenance only. Never requested at runtime.
  final String sourceUrl;
  final SourceType sourceType;
  final SourceScope scope;

  /// ISO date (yyyy-MM-dd) of the research check.
  final String checkedAt;
  final LocalizedText? limitations;
}
