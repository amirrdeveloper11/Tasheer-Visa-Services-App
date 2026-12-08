import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../domain/requirement_set.dart';

class RequirementSetCard extends StatelessWidget {
  const RequirementSetCard({
    super.key,
    required this.set,
    required this.preparedCount,
    required this.progress,
    required this.onTap,
  });

  final RequirementSet set;
  final int preparedCount;
  final double progress;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(set.title.resolve(lang), style: textTheme.titleMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(set.summary.resolve(lang), style: textTheme.bodyMedium),
              const SizedBox(height: AppSpacing.md),
              LinearProgressIndicator(
                value: progress,
                borderRadius: BorderRadius.circular(4),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                context.l10n.preparedProgress(preparedCount, set.items.length),
                style: textTheme.labelSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
