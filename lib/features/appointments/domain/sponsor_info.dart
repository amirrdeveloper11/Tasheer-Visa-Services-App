/// Which sponsor fields apply to a demo service (Section 7F, step 3).
abstract final class SponsorRules {
  static const Set<String> _sponsorRequired = {
    'family_friends',
    'personal_visit'
  };

  static bool requiresSponsor(String? optionId) =>
      _sponsorRequired.contains(optionId);

  static bool showsInvitation(String? optionId) => optionId == 'business';
}

class SponsorInfo {
  const SponsorInfo({
    this.name = '',
    this.idNumber = '',
    this.invitationNumber = '',
    this.authorizationReference = '',
  });

  final String name;
  final String idNumber;
  final String invitationNumber;
  final String authorizationReference;

  SponsorInfo copyWith({
    String? name,
    String? idNumber,
    String? invitationNumber,
    String? authorizationReference,
  }) =>
      SponsorInfo(
        name: name ?? this.name,
        idNumber: idNumber ?? this.idNumber,
        invitationNumber: invitationNumber ?? this.invitationNumber,
        authorizationReference:
            authorizationReference ?? this.authorizationReference,
      );

  bool get isEmpty =>
      name.trim().isEmpty &&
      idNumber.trim().isEmpty &&
      invitationNumber.trim().isEmpty &&
      authorizationReference.trim().isEmpty;

  Map<String, dynamic> toJson() => {
        'name': name,
        'idNumber': idNumber,
        'invitationNumber': invitationNumber,
        'authorizationReference': authorizationReference,
      };

  factory SponsorInfo.fromJson(Map<String, dynamic> j) => SponsorInfo(
        name: j['name'] as String? ?? '',
        idNumber: j['idNumber'] as String? ?? '',
        invitationNumber: j['invitationNumber'] as String? ?? '',
        authorizationReference: j['authorizationReference'] as String? ?? '',
      );
}
