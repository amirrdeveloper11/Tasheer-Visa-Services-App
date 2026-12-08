import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../domain/applicant.dart';
import '../booking_provider.dart';
import '../widgets/family_member_sheet.dart';

class FamilyStep extends StatelessWidget {
  const FamilyStep({super.key});

  Future<Applicant?> _openSheet(BuildContext context, [Applicant? initial]) {
    final today = context.read<BookingProvider>().today;
    return showModalBottomSheet<Applicant>(
      context: context,
      isScrollControlled: true,
      builder: (_) => FamilyMemberSheet(initial: initial, today: today),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final booking = context.watch<BookingProvider>();
    final family = booking.draft.family;
    final textTheme = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Text(l10n.familyIntro, style: textTheme.bodyMedium),
        const SizedBox(height: AppSpacing.sm),
        Text(l10n.applicantCount(booking.draft.applicantCount),
            style: textTheme.titleMedium),
        const SizedBox(height: AppSpacing.md),
        Card(
          child: ListTile(
            leading: const Icon(Icons.person),
            title: Text(booking.draft.primary.fullName),
            subtitle: Text(l10n.primaryApplicant),
          ),
        ),
        for (var i = 0; i < family.length; i++)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.sm),
            child: Card(
              child: ListTile(
                leading: const Icon(Icons.group_outlined),
                title: Text(family[i].fullName),
                subtitle: Text(family[i].passportNumber),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: l10n.edit,
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () async {
                        final result = await _openSheet(context, family[i]);
                        if (result != null) {
                          booking.updateFamilyMember(i, result);
                        }
                      },
                    ),
                    IconButton(
                      tooltip: l10n.remove,
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => booking.removeFamilyMember(i),
                    ),
                  ],
                ),
              ),
            ),
          ),
        const SizedBox(height: AppSpacing.md),
        OutlinedButton.icon(
          icon: const Icon(Icons.person_add_alt),
          label: Text(l10n.addFamilyMember),
          onPressed: () async {
            final result = await _openSheet(context);
            if (result != null) booking.addFamilyMember(result);
          },
        ),
      ],
    );
  }
}
