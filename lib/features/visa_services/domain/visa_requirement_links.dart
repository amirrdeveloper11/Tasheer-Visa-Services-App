/// Maps catalogue options to the requirement set that documents them.
/// Options without a dedicated, sourced set point to the generic form-fields
/// set; nothing is invented for them.
abstract final class VisaRequirementLinks {
  static const Map<String, String> _links = {
    'tourism': 'tourism',
    'business': 'business_visit',
    'umrah': 'umrah_hajj',
    'hajj': 'umrah_hajj',
    'personal_visit': 'personal_visit',
  };

  static String setFor(String optionId) => _links[optionId] ?? 'form_fields';

  static bool hasDedicatedSet(String optionId) => _links.containsKey(optionId);
}
