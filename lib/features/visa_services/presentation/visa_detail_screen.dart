import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/info_row.dart';
import '../../../core/widgets/source_tile.dart';
import '../../appointments/presentation/booking_provider.dart';
import '../domain/visa_requirement_links.dart';
import 'visa_catalogue_provider.dart';

class VisaDetailScreen extends StatelessWidget {
  const VisaDetailScreen({super.key, required this.optionId});

  final String optionId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final catalogue = context.read<VisaCatalogueProvider>();
    final option = catalogue.optionById(optionId);
    final group = catalogue.groupOfOption(optionId);
    if (option == null || group == null) {
      return Scaffold(
        appBar: AppBar(),
        body: EmptyState(icon: Icons.search_off, message: l10n.noResults),
      );
    }
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(option.name(lang))),
      body: ResponsiveBody(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          children: [
            DemoBanner(message: l10n.demoAppDisclaimer),
            const SizedBox(height: AppSpacing.md),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(option.name(lang), style: textTheme.titleLarge),
                    InfoRow(label: l10n.categoryLabel, value: group.name(lang)),
                    InfoRow(label: l10n.availabilityLabel, value: null),
                    InfoRow(label: l10n.processingLabel, value: null),
                    InfoRow(label: l10n.officialFeeLabel, value: null),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            FilledButton.icon(
              icon: const Icon(Icons.event_available_outlined),
              onPressed: () {
                context.read<BookingProvider>()
                  ..start()
                  ..update((d) => d.serviceOptionId = optionId);
                context.push('/booking');
              },
              label: Text(l10n.bookButton),
            ),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton.icon(
              icon: const Icon(Icons.checklist_outlined),
              onPressed: () => context.push(
                  '/requirements/${VisaRequirementLinks.setFor(optionId)}'),
              label: Text(l10n.viewRequirements),
            ),
            if (!VisaRequirementLinks.hasDedicatedSet(optionId))
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Text(l10n.noDedicatedRequirements,
                    style: textTheme.bodySmall),
              ),
            const SizedBox(height: AppSpacing.lg),
            Text(l10n.relatedServices, style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              children: [
                for (final o in group.options.where((o) => o.id != optionId))
                  ActionChip(
                    label: Text(o.name(lang)),
                    onPressed: () => context.push('/visa/${o.id}'),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(l10n.sourcesTitle, style: textTheme.titleMedium),
            SourceTile(source: group.source),
          ],
        ),
      ),
    );
  }
}
