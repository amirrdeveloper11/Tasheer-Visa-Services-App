/// Pure validation rules. UI maps [FieldIssue] to localized messages.
enum FieldIssue {
  required,
  invalidPhone,
  invalidEmail,
  invalidPassportNumber,
  invalidId,
  futureDate,
  dateRequired,
  expiryBeforeIssue,
  passportExpired,
  tooShort,
}

abstract final class FieldRules {
  static final RegExp _phone = RegExp(r'^\+?[0-9]{7,15}$');
  static final RegExp _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final RegExp _passport = RegExp(r'^[A-Za-z0-9]{6,12}$');
  static final RegExp _id = RegExp(r'^[0-9]{6,15}$');

  static bool isBlank(String? v) => v == null || v.trim().isEmpty;

  static FieldIssue? required(String? v) =>
      isBlank(v) ? FieldIssue.required : null;

  static FieldIssue? minLength(String? v, int min) {
    if (isBlank(v)) return FieldIssue.required;
    return v!.trim().length < min ? FieldIssue.tooShort : null;
  }

  static FieldIssue? phone(String? v) {
    if (isBlank(v)) return FieldIssue.required;
    final digits = v!.replaceAll(RegExp(r'[\s\-()]'), '');
    return _phone.hasMatch(digits) ? null : FieldIssue.invalidPhone;
  }

  static FieldIssue? email(String? v) {
    if (isBlank(v)) return FieldIssue.required;
    return _email.hasMatch(v!.trim()) ? null : FieldIssue.invalidEmail;
  }

  static FieldIssue? passportNumber(String? v) {
    if (isBlank(v)) return FieldIssue.required;
    return _passport.hasMatch(v!.trim())
        ? null
        : FieldIssue.invalidPassportNumber;
  }

  static FieldIssue? idNumber(String? v) {
    if (isBlank(v)) return FieldIssue.required;
    return _id.hasMatch(v!.trim()) ? null : FieldIssue.invalidId;
  }

  /// Validates only when something was entered.
  static FieldIssue? optionalIdNumber(String? v) =>
      isBlank(v) ? null : idNumber(v);

  static FieldIssue? birthDate(DateTime? d, DateTime today) {
    if (d == null) return FieldIssue.dateRequired;
    return d.isAfter(today) ? FieldIssue.futureDate : null;
  }

  static FieldIssue? issueDate(DateTime? d, DateTime today) {
    if (d == null) return FieldIssue.dateRequired;
    return d.isAfter(today) ? FieldIssue.futureDate : null;
  }

  static FieldIssue? expiryDate(
      DateTime? issue, DateTime? expiry, DateTime today) {
    if (expiry == null) return FieldIssue.dateRequired;
    if (!expiry.isAfter(today)) return FieldIssue.passportExpired;
    if (issue != null && !expiry.isAfter(issue)) {
      return FieldIssue.expiryBeforeIssue;
    }
    return null;
  }
}
