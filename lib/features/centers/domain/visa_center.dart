import '../../../core/domain/localized_text.dart';
import '../../../core/domain/source_reference.dart';

/// A visa service center. Null fields mean "not publicly confirmed".
class VisaCenter {
  const VisaCenter({
    required this.id,
    required this.name,
    required this.reportedName,
    required this.country,
    required this.city,
    required this.district,
    required this.sources,
    this.isDemoRepresentation = true,
    this.streetAddress,
    this.phone,
    this.branchEmail,
    this.workingHours,
    this.generalContactEmail,
  });

  final String id;
  final LocalizedText name;
  final LocalizedText reportedName;
  final LocalizedText country;
  final LocalizedText city;
  final LocalizedText district;
  final List<SourceReference> sources;
  final bool isDemoRepresentation;
  final String? streetAddress;
  final String? phone;
  final String? branchEmail;
  final String? workingHours;

  /// Corporate contact, NOT a verified local branch contact.
  final String? generalContactEmail;

  String location(String lang) =>
      '${district.resolve(lang)}, ${city.resolve(lang)}, ${country.resolve(lang)}';

  bool matches(String query, String lang) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return [name, reportedName, city, district, country]
        .any((t) => t.en.toLowerCase().contains(q) || t.ar.contains(q));
  }
}
