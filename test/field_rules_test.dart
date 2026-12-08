import 'package:flutter_test/flutter_test.dart';
import 'package:tasheer/core/utils/field_rules.dart';

void main() {
  final today = DateTime(2026, 11, 8);

  test('required / minLength', () {
    expect(FieldRules.required(' '), FieldIssue.required);
    expect(FieldRules.required('x'), isNull);
    expect(FieldRules.minLength('short', 10), FieldIssue.tooShort);
    expect(FieldRules.minLength('long enough text', 10), isNull);
  });

  test('phone, email, passport, id', () {
    expect(FieldRules.phone('+963 11 123 4567'), isNull);
    expect(FieldRules.phone('abc'), FieldIssue.invalidPhone);
    expect(FieldRules.email('a@b.co'), isNull);
    expect(FieldRules.email('nope'), FieldIssue.invalidEmail);
    expect(FieldRules.passportNumber('P1234567'), isNull);
    expect(FieldRules.passportNumber('12'), FieldIssue.invalidPassportNumber);
    expect(FieldRules.idNumber('1234567890'), isNull);
    expect(FieldRules.idNumber('12ab'), FieldIssue.invalidId);
    expect(FieldRules.optionalIdNumber(''), isNull);
  });

  test('date rules', () {
    expect(FieldRules.birthDate(null, today), FieldIssue.dateRequired);
    expect(FieldRules.birthDate(DateTime(2030), today), FieldIssue.futureDate);
    expect(FieldRules.birthDate(DateTime(1990), today), isNull);
    expect(FieldRules.issueDate(DateTime(2027), today), FieldIssue.futureDate);
    expect(FieldRules.expiryDate(DateTime(2020), DateTime(2026, 1, 1), today),
        FieldIssue.passportExpired);
    expect(FieldRules.expiryDate(DateTime(2031), DateTime(2030), today),
        FieldIssue.expiryBeforeIssue);
    expect(
        FieldRules.expiryDate(DateTime(2020), DateTime(2030), today), isNull);
  });
}
