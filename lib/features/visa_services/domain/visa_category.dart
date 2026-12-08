import '../../../core/domain/source_reference.dart';

class VisaOption {
  const VisaOption(
      {required this.id, required this.nameEn, required this.nameAr});

  final String id;
  final String nameEn;
  final String nameAr;

  String name(String languageCode) => languageCode == 'ar' ? nameAr : nameEn;
}

/// A national-portal visa group (catalogue reference, not Damascus availability).
class VisaCategoryGroup {
  const VisaCategoryGroup({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.options,
    required this.source,
  });

  final String id;
  final String nameEn;
  final String nameAr;
  final List<VisaOption> options;
  final SourceReference source;

  String name(String languageCode) => languageCode == 'ar' ? nameAr : nameEn;
}
