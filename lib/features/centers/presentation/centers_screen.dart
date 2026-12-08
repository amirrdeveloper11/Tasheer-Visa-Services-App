import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/tab_hero.dart';
import 'center_card.dart';
import 'centers_provider.dart';

class CentersScreen extends StatelessWidget {
  const CentersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final centers = context.watch<CentersProvider>().filtered(lang);
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        TabHero(title: l10n.navCenters, subtitle: l10n.centersSubtitle),
        ResponsiveBody(
          child: Column(
            children: [
              const SizedBox(height: AppSpacing.md),
              TextField(
                onChanged: context.read<CentersProvider>().setQuery,
                decoration: InputDecoration(
                  hintText: l10n.searchHint,
                  prefixIcon: const Icon(Icons.search),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              if (centers.isEmpty)
                SizedBox(
                  height: 280,
                  child: EmptyState(
                      icon: Icons.search_off, message: l10n.noResults),
                ),
              for (final center in centers) ...[
                CenterCard(
                  center: center,
                  onTap: () => context.push('/centers/${center.id}'),
                ),
                const SizedBox(height: AppSpacing.md),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
