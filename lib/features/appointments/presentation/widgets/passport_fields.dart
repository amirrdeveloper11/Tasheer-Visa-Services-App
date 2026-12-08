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
import 'identity_fields.dart';

/// Demo passport inputs with issue/expiry relationship validation.
class PassportFields extends StatefulWidget {
  const PassportFields({
    super.key,
    required this.initial,
    required this.onEdit,
    required this.today,
  });

  final Applicant initial;
  final ApplicantEdit onEdit;
  final DateTime today;

  @override
  State<PassportFields> createState() => _PassportFieldsState();
}

class _PassportFieldsState extends State<PassportFields> {
  late DateTime? _issue = widget.initial.passportIssueDate;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final today = widget.today;
    return Column(
      children: [
        AppTextField(
          label: l.fieldPassportNumber,
          initialValue: widget.initial.passportNumber,
          textDirection: TextDirection.ltr,
          onChanged: (v) => widget.onEdit((a) => a.copyWith(passportNumber: v)),
          validator: (v) => fieldMessage(l, FieldRules.passportNumber(v)),
        ),
        DropdownField<PassportType>(
          label: l.fieldPassportType,
          value: widget.initial.passportType,
          items: PassportType.values,
          labelOf: (t) => passportTypeLabel(l, t),
          onChanged: (v) => widget.onEdit((a) => a.copyWith(passportType: v)),
          validator: (v) => v == null ? l.errRequired : null,
        ),
        DateField(
          label: l.fieldIssueDate,
          initialValue: widget.initial.passportIssueDate,
          firstDate: DateTime(1990),
          lastDate: today,
          onChanged: (v) {
            _issue = v;
            widget.onEdit((a) => a.copyWith(passportIssueDate: v));
          },
          validator: (v) => fieldMessage(l, FieldRules.issueDate(v, today)),
        ),
        DateField(
          label: l.fieldExpiryDate,
          initialValue: widget.initial.passportExpiryDate,
          firstDate: DateTime(1990),
          lastDate: DateTime(today.year + 30),
          onChanged: (v) =>
              widget.onEdit((a) => a.copyWith(passportExpiryDate: v)),
          validator: (v) =>
              fieldMessage(l, FieldRules.expiryDate(_issue, v, today)),
        ),
        AppTextField(
          label: l.fieldAuthority,
          initialValue: widget.initial.passportAuthority,
          onChanged: (v) =>
              widget.onEdit((a) => a.copyWith(passportAuthority: v)),
          validator: (v) => fieldMessage(l, FieldRules.required(v)),
        ),
      ],
    );
  }
}
