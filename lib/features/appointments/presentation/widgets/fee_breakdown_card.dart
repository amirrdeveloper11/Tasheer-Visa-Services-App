import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../domain/fee_calculator.dart';

class FeeBreakdownCard extends StatelessWidget {
  const FeeBreakdownCard({super.key, required this.breakdown});

  final FeeBreakdown breakdown;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.feeBreakdownTitle, style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.sm),
            for (final line in breakdown.lines)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Expanded(child: Text(line.label.resolve(lang))),
                    Text(l10n.demoUnits(line.amount)),
                  ],
                ),
              ),
            const Divider(),
            Row(
              children: [
                Expanded(
                    child: Text(l10n.feeTotal, style: textTheme.titleSmall)),
                Text(l10n.demoUnits(breakdown.total),
                    style: textTheme.titleSmall),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(l10n.extrasNote, style: textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
