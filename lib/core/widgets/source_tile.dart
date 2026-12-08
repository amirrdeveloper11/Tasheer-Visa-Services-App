import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import '../domain/source_reference.dart';
import '../localization/l10n_extension.dart';
import '../utils/provenance_label.dart';
import 'provenance_chip.dart';

/// Shows a source's name, link text (not tappable: the app is offline),
/// scope, check date and limitations.
class SourceTile extends StatelessWidget {
  const SourceTile({super.key, required this.source});

  final SourceReference source;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final textTheme = Theme.of(context).textTheme;
    final limits = source.limitations?.resolve(lang);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(source.sourceName, style: textTheme.titleSmall),
          SelectableText(source.sourceUrl,
              textDirection: TextDirection.ltr, style: textTheme.bodySmall),
          const SizedBox(height: AppSpacing.xs),
          Wrap(
            spacing: AppSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ProvenanceChip(label: provenanceLabel(l10n, source.sourceType)),
              Text(scopeLabel(l10n, source.scope), style: textTheme.labelSmall),
              Text(l10n.sourceCheckedOn(source.checkedAt),
                  style: textTheme.labelSmall),
            ],
          ),
          if (limits != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text('${l10n.limitationsLabel}: $limits',
                style: textTheme.bodySmall),
          ],
        ],
      ),
    );
  }
}
