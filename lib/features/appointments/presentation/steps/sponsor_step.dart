import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/utils/field_messages.dart';
import '../../../../core/utils/field_rules.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/sponsor_info.dart';
import '../booking_provider.dart';

class SponsorStep extends StatelessWidget {
  const SponsorStep({super.key, required this.formKey});

  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final p = context.read<BookingProvider>();
    final serviceId = p.draft.serviceOptionId;
    final needsSponsor = SponsorRules.requiresSponsor(serviceId);
    final s = p.draft.sponsor;
    return Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          if (!needsSponsor)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: Text(l.sponsorOptionalNote),
            ),
          if (needsSponsor) ...[
            AppTextField(
              label: l.fieldSponsorName,
              initialValue: s.name,
              onChanged: (v) => p.editSponsor((x) => x.copyWith(name: v)),
              validator: (v) => fieldMessage(l, FieldRules.required(v)),
            ),
            AppTextField(
              label: l.fieldSponsorId,
              initialValue: s.idNumber,
              keyboardType: TextInputType.number,
              textDirection: TextDirection.ltr,
              onChanged: (v) => p.editSponsor((x) => x.copyWith(idNumber: v)),
              validator: (v) => fieldMessage(l, FieldRules.idNumber(v)),
            ),
          ],
          if (SponsorRules.showsInvitation(serviceId))
            AppTextField(
              label: l.fieldInvitation,
              initialValue: s.invitationNumber,
              textDirection: TextDirection.ltr,
              onChanged: (v) =>
                  p.editSponsor((x) => x.copyWith(invitationNumber: v)),
            ),
          AppTextField(
            label: l.fieldAuthorization,
            initialValue: s.authorizationReference,
            textDirection: TextDirection.ltr,
            onChanged: (v) =>
                p.editSponsor((x) => x.copyWith(authorizationReference: v)),
          ),
        ],
      ),
    );
  }
}
