import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/widgets/provenance_chip.dart';
import '../domain/visa_center.dart';

class CenterCard extends StatelessWidget {
  const CenterCard({super.key, required this.center, required this.onTap});

  final VisaCenter center;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              const Icon(Icons.location_city_outlined, size: 36),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(center.name.resolve(lang),
                        style: textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.xs),
                    Text(center.location(lang), style: textTheme.bodyMedium),
                    const SizedBox(height: AppSpacing.sm),
                    ProvenanceChip(label: l10n.provenanceDemoOnly, demo: true),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
