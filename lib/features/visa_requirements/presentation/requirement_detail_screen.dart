import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/source_tile.dart';
import '../domain/requirement_set.dart';
import 'evidence_chip.dart';
import 'requirements_provider.dart';

class RequirementDetailScreen extends StatelessWidget {
  const RequirementDetailScreen({super.key, required this.setId});

  final String setId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final provider = context.watch<RequirementsProvider>();
    final set = provider.byId(setId);
    return Scaffold(
      appBar:
          AppBar(title: Text(set?.title.resolve(lang) ?? l10n.navRequirements)),
      body: set == null
          ? EmptyState(icon: Icons.rule, message: l10n.requirementsNotFound)
          : _Body(set: set, provider: provider, lang: lang),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.set, required this.provider, required this.lang});

  final RequirementSet set;
  final RequirementsProvider provider;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return ResponsiveBody(
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        children: [
          DemoBanner(message: l10n.requirementsDisclaimer),
          const SizedBox(height: AppSpacing.md),
          Text(set.summary.resolve(lang), style: textTheme.bodyLarge),
          const SizedBox(height: AppSpacing.md),
          LinearProgressIndicator(
            value: provider.progress(set),
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            l10n.preparedProgress(
                provider.preparedCount(set), set.items.length),
            style: textTheme.labelMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          for (final item in set.items)
            Card(
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: CheckboxListTile(
                value: provider.isPrepared(item.id),
                onChanged: (v) => context
                    .read<RequirementsProvider>()
                    .setPrepared(item.id, v ?? false),
                title: Text(item.text.resolve(lang)),
                subtitle: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: EvidenceChip(level: item.evidence),
                ),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ),
          ExpansionTile(
            initiallyExpanded: true,
            title: Text(l10n.warningsTitle),
            children: [
              for (final warning in set.warnings)
                ListTile(
                  leading: const Icon(Icons.warning_amber_rounded),
                  title: Text(warning.resolve(lang)),
                ),
            ],
          ),
          ExpansionTile(
            title: Text(l10n.sourcesTitle),
            childrenPadding:
                const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [SourceTile(source: set.source)],
          ),
        ],
      ),
    );
  }
}
