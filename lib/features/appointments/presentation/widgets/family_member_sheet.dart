import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../domain/applicant.dart';
import 'identity_fields.dart';
import 'passport_fields.dart';

/// Bottom-sheet form; each family member is validated independently.
class FamilyMemberSheet extends StatefulWidget {
  const FamilyMemberSheet({super.key, this.initial, required this.today});

  final Applicant? initial;
  final DateTime today;

  @override
  State<FamilyMemberSheet> createState() => _FamilyMemberSheetState();
}

class _FamilyMemberSheetState extends State<FamilyMemberSheet> {
  final _formKey = GlobalKey<FormState>();
  late Applicant _value = widget.initial ?? const Applicant();

  void _edit(Applicant Function(Applicant a) change) => _value = change(_value);

  void _save() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(context).pop(_value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
        left: AppSpacing.md,
        right: AppSpacing.md,
      ),
      child: Form(
        key: _formKey,
        child: ListView(
          shrinkWrap: true,
          children: [
            IdentityFields(
                initial: _value,
                onEdit: _edit,
                today: widget.today,
                full: false),
            PassportFields(initial: _value, onEdit: _edit, today: widget.today),
            FilledButton(onPressed: _save, child: Text(l10n.save)),
            const SizedBox(height: AppSpacing.md),
          ],
        ),
      ),
    );
  }
}
