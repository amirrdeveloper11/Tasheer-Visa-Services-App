import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/utils/field_messages.dart';
import '../../../core/utils/field_rules.dart';
import '../../../core/widgets/app_text_field.dart';
import 'profile_provider.dart';

class EditProfileSheet extends StatefulWidget {
  const EditProfileSheet({super.key, required this.initial});

  final UserProfile initial;

  @override
  State<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<EditProfileSheet> {
  final _formKey = GlobalKey<FormState>();
  late String _name = widget.initial.name;
  late String _email = widget.initial.email;
  late String _phone = widget.initial.phone;

  void _save() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(context).pop(UserProfile(
          name: _name.trim(), email: _email.trim(), phone: _phone.trim()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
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
            Text(l.editProfile, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              label: l.fieldFullName,
              initialValue: _name,
              onChanged: (v) => _name = v,
              validator: (v) => fieldMessage(l, FieldRules.required(v)),
            ),
            AppTextField(
              label: l.fieldEmail,
              initialValue: _email,
              textDirection: TextDirection.ltr,
              keyboardType: TextInputType.emailAddress,
              onChanged: (v) => _email = v,
              validator: (v) => fieldMessage(l, FieldRules.email(v)),
            ),
            AppTextField(
              label: l.fieldMobile,
              initialValue: _phone,
              textDirection: TextDirection.ltr,
              keyboardType: TextInputType.phone,
              onChanged: (v) => _phone = v,
              validator: (v) => fieldMessage(l, FieldRules.phone(v)),
            ),
            FilledButton(onPressed: _save, child: Text(l.save)),
            const SizedBox(height: AppSpacing.md),
          ],
        ),
      ),
    );
  }
}
