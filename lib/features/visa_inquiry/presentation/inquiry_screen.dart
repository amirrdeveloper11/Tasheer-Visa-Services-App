import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import '../../../core/utils/field_messages.dart';
import '../../../core/utils/field_rules.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../core/widgets/dropdown_field.dart';
import '../domain/inquiry.dart';
import 'inquiry_provider.dart';

String _categoryLabel(AppLocalizations l, InquiryCategory c) => switch (c) {
      InquiryCategory.general => l.inquiryGeneral,
      InquiryCategory.requirements => l.inquiryRequirements,
      InquiryCategory.booking => l.inquiryBooking,
      InquiryCategory.tracking => l.inquiryTracking,
      InquiryCategory.other => l.inquiryOther,
    };

class InquiryScreen extends StatefulWidget {
  const InquiryScreen({super.key});

  @override
  State<InquiryScreen> createState() => _InquiryScreenState();
}

class _InquiryScreenState extends State<InquiryScreen> {
  final _formKey = GlobalKey<FormState>();
  InquiryCategory _category = InquiryCategory.general;
  String _name = '';
  String _email = '';
  String _ref = '';
  String _message = '';
  Inquiry? _submitted;
  bool _busy = false;

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _busy = true);
    final result = await context.read<InquiryProvider>().submit(
          category: _category,
          name: _name,
          email: _email,
          message: _message,
          applicationReference: _ref,
        );
    if (!mounted) return;
    setState(() {
      _busy = false;
      _submitted = result;
    });
  }

  void _reset() => setState(() {
        _submitted = null;
        _category = InquiryCategory.general;
        _name = _email = _ref = _message = '';
      });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final done = _submitted;
    return Scaffold(
      appBar: AppBar(title: Text(l.inquiryTitle)),
      body: ResponsiveBody(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          children: [
            DemoBanner(message: l.inquiryDisclaimer),
            const SizedBox(height: AppSpacing.md),
            if (done != null) ...[
              Icon(Icons.mark_email_read_outlined,
                  size: 56, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: AppSpacing.sm),
              Text(l.inquirySent,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: AppSpacing.sm),
              Text('${l.inquiryReference}: ${done.reference}',
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.ltr),
              const SizedBox(height: AppSpacing.lg),
              OutlinedButton(onPressed: _reset, child: Text(l.inquiryNew)),
            ] else
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    DropdownField<InquiryCategory>(
                      label: l.inquiryCategory,
                      value: _category,
                      items: InquiryCategory.values,
                      labelOf: (c) => _categoryLabel(l, c),
                      onChanged: (v) => setState(() => _category = v),
                    ),
                    AppTextField(
                      label: l.fieldFullName,
                      initialValue: _name,
                      onChanged: (v) => _name = v,
                      validator: (v) => fieldMessage(l, FieldRules.required(v)),
                    ),
                    AppTextField(
                      label: l.fieldEmail,
                      initialValue: _email,
                      keyboardType: TextInputType.emailAddress,
                      textDirection: TextDirection.ltr,
                      onChanged: (v) => _email = v,
                      validator: (v) => fieldMessage(l, FieldRules.email(v)),
                    ),
                    AppTextField(
                      label: l.inquiryApplicationRef,
                      initialValue: _ref,
                      textDirection: TextDirection.ltr,
                      onChanged: (v) => _ref = v,
                    ),
                    AppTextField(
                      label: l.inquiryMessage,
                      initialValue: _message,
                      maxLines: 5,
                      maxLength: 1000,
                      onChanged: (v) => _message = v,
                      validator: (v) =>
                          fieldMessage(l, FieldRules.minLength(v, 10)),
                    ),
                    FilledButton(
                      onPressed: _busy ? null : _submit,
                      child: Text(l.inquirySubmit),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
