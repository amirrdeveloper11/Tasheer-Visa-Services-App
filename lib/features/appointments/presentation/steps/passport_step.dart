import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_spacing.dart';
import '../booking_provider.dart';
import '../widgets/passport_fields.dart';

class PassportStep extends StatelessWidget {
  const PassportStep({super.key, required this.formKey});

  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    final p = context.read<BookingProvider>();
    return Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          PassportFields(
            initial: p.draft.primary,
            onEdit: p.editPrimary,
            today: p.today,
          ),
        ],
      ),
    );
  }
}
