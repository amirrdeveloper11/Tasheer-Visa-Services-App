import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/utils/provenance_label.dart';
import '../../../core/widgets/provenance_chip.dart';
import '../domain/visa_category.dart';

class VisaGroupCard extends StatelessWidget {
  const VisaGroupCard({super.key, required this.group});

  final VisaCategoryGroup group;

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(group.name(lang), style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                for (final option in group.options)
                  ActionChip(
                    label: Text(option.name(lang)),
                    onPressed: () => context.push('/visa/${option.id}'),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.availabilityNotConfirmed, style: textTheme.bodySmall),
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.sm,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ProvenanceChip(
                    label: provenanceLabel(l10n, group.source.sourceType)),
                Text(l10n.sourceCheckedOn(group.source.checkedAt),
                    style: textTheme.labelSmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
