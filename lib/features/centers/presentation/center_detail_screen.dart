import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/info_row.dart';
import '../../../core/widgets/source_tile.dart';
import '../domain/visa_center.dart';
import 'centers_provider.dart';

class CenterDetailScreen extends StatelessWidget {
  const CenterDetailScreen({super.key, required this.centerId});

  final String centerId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final center = context.read<CentersProvider>().byId(centerId);
    return Scaffold(
      appBar:
          AppBar(title: Text(center?.name.resolve(lang) ?? l10n.navCenters)),
      body: center == null
          ? EmptyState(icon: Icons.location_off, message: l10n.centerNotFound)
          : _Body(center: center, lang: lang),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.center, required this.lang});

  final VisaCenter center;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return ResponsiveBody(
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        children: [
          DemoBanner(message: l10n.demoCenterNote),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InfoRow(
                      label: l10n.centerReportedName,
                      value: center.reportedName.resolve(lang)),
                  InfoRow(
                      label: l10n.centerLocation, value: center.location(lang)),
                  Text(l10n.districtLevelOnly, style: textTheme.bodySmall),
                  const Divider(height: AppSpacing.lg),
                  InfoRow(
                      label: l10n.centerStreetAddress,
                      value: center.streetAddress),
                  InfoRow(label: l10n.centerPhone, value: center.phone),
                  InfoRow(label: l10n.centerEmail, value: center.branchEmail),
                  InfoRow(label: l10n.centerHours, value: center.workingHours),
                  InfoRow(label: l10n.centerServices, value: null),
                  if (center.generalContactEmail != null) ...[
                    const Divider(height: AppSpacing.lg),
                    InfoRow(
                        label: l10n.generalContact,
                        value: center.generalContactEmail),
                    Text(l10n.generalContactNote, style: textTheme.bodySmall),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(l10n.sourcesTitle, style: textTheme.titleMedium),
          for (final source in center.sources) SourceTile(source: source),
        ],
      ),
    );
  }
}
