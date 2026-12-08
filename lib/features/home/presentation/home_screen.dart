import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../profile/presentation/profile_provider.dart';
import '../../visa_services/presentation/visa_catalogue_provider.dart';
import '../../visa_services/presentation/visa_category_rail.dart';
import '../../visa_services/presentation/visa_group_card.dart';
import 'home_center_card.dart';
import 'home_header.dart';
import 'home_promo_carousel.dart';
import 'home_quick_actions.dart';
import 'home_upcoming_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final name = context.select<ProfileProvider, String>((p) => p.profile.name);
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        HomeHeader(name: name),
        const ResponsiveBody(child: _HomeBody()),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }
}

/// Switches between the dashboard and search results; only this subtree
/// rebuilds while the user types.
class _HomeBody extends StatelessWidget {
  const _HomeBody();

  @override
  Widget build(BuildContext context) {
    final query = context.select<VisaCatalogueProvider, String>((c) => c.query);
    return query.trim().isEmpty ? const _Dashboard() : const _SearchResults();
  }
}

class _Dashboard extends StatelessWidget {
  const _Dashboard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    const gap = SizedBox(height: AppSpacing.lg);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DemoBanner(message: l10n.demoAppDisclaimer),
        gap,
        Text(l10n.quickServicesTitle, style: textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        const HomeQuickActions(),
        gap,
        const HomePromoCarousel(),
        gap,
        Text(l10n.visaCategoriesTitle, style: textTheme.titleMedium),
        const SizedBox(height: AppSpacing.xs),
        Text(l10n.homeCatalogueNote, style: textTheme.bodySmall),
        const SizedBox(height: AppSpacing.sm + 4),
        const VisaCategoryRail(),
        gap,
        const HomeUpcomingCard(),
        gap,
        const HomeCenterCard(),
        gap,
        Card(
          child: ListTile(
            leading: const Icon(Icons.lightbulb_outline),
            title: Text(l10n.helpfulInfoTitle),
            subtitle: Text(l10n.helpfulInfoBody),
            onTap: () => context.push('/notifications'),
          ),
        ),
      ],
    );
  }
}

class _SearchResults extends StatelessWidget {
  const _SearchResults();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final groups = context.watch<VisaCatalogueProvider>().filtered();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.searchResultsTitle,
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        if (groups.isEmpty) Text(l10n.noResults),
        for (final group in groups) ...[
          VisaGroupCard(group: group),
          const SizedBox(height: AppSpacing.md),
        ],
      ],
    );
  }
}
