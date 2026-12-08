import '../../../core/utils/field_rules.dart';
import 'booking_enums.dart';

class Applicant {
  const Applicant({
    this.fullName = '',
    this.nationality = '',
    this.dateOfBirth,
    this.gender,
    this.maritalStatus,
    this.occupation = '',
    this.mobile = '',
    this.email = '',
    this.address = '',
    this.passportNumber = '',
    this.passportType,
    this.passportIssueDate,
    this.passportExpiryDate,
    this.passportAuthority = '',
  });

  final String fullName;
  final String nationality;
  final DateTime? dateOfBirth;
  final Gender? gender;
  final MaritalStatus? maritalStatus;
  final String occupation;
  final String mobile;
  final String email;
  final String address;
  final String passportNumber;
  final PassportType? passportType;
  final DateTime? passportIssueDate;
  final DateTime? passportExpiryDate;
  final String passportAuthority;

  Applicant copyWith({
    String? fullName,
    String? nationality,
    DateTime? dateOfBirth,
    Gender? gender,
    MaritalStatus? maritalStatus,
    String? occupation,
    String? mobile,
    String? email,
    String? address,
    String? passportNumber,
    PassportType? passportType,
    DateTime? passportIssueDate,
    DateTime? passportExpiryDate,
    String? passportAuthority,
  }) =>
      Applicant(
        fullName: fullName ?? this.fullName,
        nationality: nationality ?? this.nationality,
        dateOfBirth: dateOfBirth ?? this.dateOfBirth,
        gender: gender ?? this.gender,
        maritalStatus: maritalStatus ?? this.maritalStatus,
        occupation: occupation ?? this.occupation,
        mobile: mobile ?? this.mobile,
        email: email ?? this.email,
        address: address ?? this.address,
        passportNumber: passportNumber ?? this.passportNumber,
        passportType: passportType ?? this.passportType,
        passportIssueDate: passportIssueDate ?? this.passportIssueDate,
        passportExpiryDate: passportExpiryDate ?? this.passportExpiryDate,
        passportAuthority: passportAuthority ?? this.passportAuthority,
      );

  bool _basicsValid(DateTime today) =>
      FieldRules.required(fullName) == null &&
      FieldRules.required(nationality) == null &&
      FieldRules.birthDate(dateOfBirth, today) == null &&
      gender != null;

  bool isIdentityValid(DateTime today) =>
      _basicsValid(today) &&
      maritalStatus != null &&
      FieldRules.required(occupation) == null &&
      FieldRules.phone(mobile) == null &&
      FieldRules.email(email) == null &&
      FieldRules.required(address) == null;

  bool isPassportValid(DateTime today) =>
      FieldRules.passportNumber(passportNumber) == null &&
      passportType != null &&
      FieldRules.issueDate(passportIssueDate, today) == null &&
      FieldRules.expiryDate(passportIssueDate, passportExpiryDate, today) ==
          null &&
      FieldRules.required(passportAuthority) == null;

  /// Family members need the basics plus a valid passport.
  bool isFamilyMemberValid(DateTime today) =>
      _basicsValid(today) && isPassportValid(today);

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'nationality': nationality,
        'dateOfBirth': dateOfBirth?.toIso8601String(),
        'gender': gender?.name,
        'maritalStatus': maritalStatus?.name,
        'occupation': occupation,
        'mobile': mobile,
        'email': email,
        'address': address,
        'passportNumber': passportNumber,
        'passportType': passportType?.name,
        'passportIssueDate': passportIssueDate?.toIso8601String(),
        'passportExpiryDate': passportExpiryDate?.toIso8601String(),
        'passportAuthority': passportAuthority,
      };

  factory Applicant.fromJson(Map<String, dynamic> j) => Applicant(
        fullName: j['fullName'] as String? ?? '',
        nationality: j['nationality'] as String? ?? '',
        dateOfBirth: _date(j['dateOfBirth']),
        gender: _enum(Gender.values, j['gender']),
        maritalStatus: _enum(MaritalStatus.values, j['maritalStatus']),
        occupation: j['occupation'] as String? ?? '',
        mobile: j['mobile'] as String? ?? '',
        email: j['email'] as String? ?? '',
        address: j['address'] as String? ?? '',
        passportNumber: j['passportNumber'] as String? ?? '',
        passportType: _enum(PassportType.values, j['passportType']),
        passportIssueDate: _date(j['passportIssueDate']),
        passportExpiryDate: _date(j['passportExpiryDate']),
        passportAuthority: j['passportAuthority'] as String? ?? '',
      );

  static DateTime? _date(Object? v) =>
      v is String ? DateTime.tryParse(v) : null;

  static T? _enum<T extends Enum>(List<T> values, Object? name) {
    for (final v in values) {
      if (v.name == name) return v;
    }
    return null;
  }
}
