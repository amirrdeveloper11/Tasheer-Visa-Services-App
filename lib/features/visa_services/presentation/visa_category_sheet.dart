import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/utils/provenance_label.dart';
import '../../../core/widgets/provenance_chip.dart';
import '../domain/visa_category.dart';

/// Lists the services of one category; each opens the visa details screen.
class VisaCategorySheet extends StatelessWidget {
  const VisaCategorySheet({super.key, required this.group});

  final VisaCategoryGroup group;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    return SafeArea(
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.md, 0, AppSpacing.md, AppSpacing.md),
        children: [
          Text(group.name(lang), style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.xs),
          Wrap(
            spacing: AppSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ProvenanceChip(
                  label: provenanceLabel(l10n, group.source.sourceType)),
              Text(l10n.availabilityNotConfirmed,
                  style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final option in group.options)
            ListTile(
              title: Text(option.name(lang)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).pop();
                context.push('/visa/${option.id}');
              },
            ),
        ],
      ),
    );
  }
}
