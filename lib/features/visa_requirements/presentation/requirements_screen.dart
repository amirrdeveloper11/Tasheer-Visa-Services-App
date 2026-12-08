import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../core/widgets/tab_hero.dart';
import 'requirement_set_card.dart';
import 'requirements_provider.dart';

class RequirementsScreen extends StatelessWidget {
  const RequirementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final provider = context.watch<RequirementsProvider>();
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        TabHero(
            title: l10n.navRequirements, subtitle: l10n.requirementsSubtitle),
        ResponsiveBody(
          child: Column(
            children: [
              const SizedBox(height: AppSpacing.md),
              DemoBanner(message: l10n.requirementsDisclaimer),
              const SizedBox(height: AppSpacing.md),
              for (final set in provider.sets) ...[
                RequirementSetCard(
                  set: set,
                  preparedCount: provider.preparedCount(set),
                  progress: provider.progress(set),
                  onTap: () => context.push('/requirements/${set.id}'),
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
