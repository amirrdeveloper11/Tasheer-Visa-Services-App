import 'package:flutter/material.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/utils/field_messages.dart';
import '../../../../core/utils/field_rules.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/date_field.dart';
import '../../../../core/widgets/dropdown_field.dart';
import '../../domain/applicant.dart';
import '../../domain/booking_enums.dart';
import 'enum_labels.dart';

typedef ApplicantEdit = void Function(Applicant Function(Applicant a) change);

/// Identity inputs. [full] adds contact/occupation fields (primary applicant).
class IdentityFields extends StatelessWidget {
  const IdentityFields({
    super.key,
    required this.initial,
    required this.onEdit,
    required this.today,
    this.full = true,
  });

  final Applicant initial;
  final ApplicantEdit onEdit;
  final DateTime today;
  final bool full;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    String? req(String? v) => fieldMessage(l, FieldRules.required(v));
    return Column(
      children: [
        AppTextField(
          label: l.fieldFullName,
          initialValue: initial.fullName,
          onChanged: (v) => onEdit((a) => a.copyWith(fullName: v)),
          validator: req,
        ),
        AppTextField(
          label: l.fieldNationality,
          initialValue: initial.nationality,
          onChanged: (v) => onEdit((a) => a.copyWith(nationality: v)),
          validator: req,
        ),
        DateField(
          label: l.fieldDob,
          initialValue: initial.dateOfBirth,
          firstDate: DateTime(1900),
          lastDate: today,
          onChanged: (v) => onEdit((a) => a.copyWith(dateOfBirth: v)),
          validator: (v) => fieldMessage(l, FieldRules.birthDate(v, today)),
        ),
        DropdownField<Gender>(
          label: l.fieldGender,
          value: initial.gender,
          items: Gender.values,
          labelOf: (g) => genderLabel(l, g),
          onChanged: (v) => onEdit((a) => a.copyWith(gender: v)),
          validator: (v) => v == null ? l.errRequired : null,
        ),
        if (full) ...[
          DropdownField<MaritalStatus>(
            label: l.fieldMarital,
            value: initial.maritalStatus,
            items: MaritalStatus.values,
            labelOf: (m) => maritalLabel(l, m),
            onChanged: (v) => onEdit((a) => a.copyWith(maritalStatus: v)),
            validator: (v) => v == null ? l.errRequired : null,
          ),
          AppTextField(
            label: l.fieldOccupation,
            initialValue: initial.occupation,
            onChanged: (v) => onEdit((a) => a.copyWith(occupation: v)),
            validator: req,
          ),
          AppTextField(
            label: l.fieldMobile,
            initialValue: initial.mobile,
            keyboardType: TextInputType.phone,
            textDirection: TextDirection.ltr,
            onChanged: (v) => onEdit((a) => a.copyWith(mobile: v)),
            validator: (v) => fieldMessage(l, FieldRules.phone(v)),
          ),
          AppTextField(
            label: l.fieldEmail,
            initialValue: initial.email,
            keyboardType: TextInputType.emailAddress,
            textDirection: TextDirection.ltr,
            onChanged: (v) => onEdit((a) => a.copyWith(email: v)),
            validator: (v) => fieldMessage(l, FieldRules.email(v)),
          ),
          AppTextField(
            label: l.fieldAddress,
            initialValue: initial.address,
            maxLines: 2,
            maxLength: 200,
            onChanged: (v) => onEdit((a) => a.copyWith(address: v)),
            validator: req,
          ),
        ],
      ],
    );
  }
}
