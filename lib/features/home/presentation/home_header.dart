import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_shadows.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/widgets/curved_header.dart';
import '../../visa_services/presentation/visa_catalogue_provider.dart';

/// Curved hero with greeting and an overlapping search card.
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    // The shell's app bar is the same blue, so the hero continues it.
    final top = MediaQuery.paddingOf(context).top + AppSpacing.sm;
    return Stack(
      children: [
        SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 30),
            child: CurvedHeader(
              padding: EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.lg, top, AppSpacing.lg, 64),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.homeWelcome(name),
                      style: textTheme.headlineSmall
                          ?.copyWith(color: Colors.white)),
                  const SizedBox(height: AppSpacing.xs),
                  Text(l10n.tagline,
                      style: textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.85))),
                ],
              ),
            ),
          ),
        ),
        PositionedDirectional(
          start: AppSpacing.lg,
          end: AppSpacing.lg,
          bottom: 0,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.radius + 4),
                  boxShadow: AppShadows.soft(context),
                ),
                child: TextField(
                  onChanged: context.read<VisaCatalogueProvider>().setQuery,
                  decoration: InputDecoration(
                    hintText: l10n.searchHint,
                    prefixIcon: const Icon(Icons.search),
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
