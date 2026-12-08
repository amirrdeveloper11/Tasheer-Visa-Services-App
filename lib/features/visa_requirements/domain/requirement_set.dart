import '../../../core/domain/localized_text.dart';
import '../../../core/domain/source_reference.dart';

/// How strongly a requirement row is backed by a source (Section 2.1.E).
/// Deliberately no required/optional flag: sources rarely state it.
enum EvidenceLevel {
  officiallyPublished,
  formFieldOnly,
  illustrativePreparation,
  notPublished,
}

class RequirementItem {
  const RequirementItem({
    required this.id,
    required this.text,
    required this.evidence,
  });

  final String id;
  final LocalizedText text;
  final EvidenceLevel evidence;
}

class RequirementSet {
  const RequirementSet({
    required this.id,
    required this.title,
    required this.summary,
    required this.items,
    required this.warnings,
    required this.source,
  });

  final String id;
  final LocalizedText title;
  final LocalizedText summary;
  final List<RequirementItem> items;
  final List<LocalizedText> warnings;
  final SourceReference source;
}
