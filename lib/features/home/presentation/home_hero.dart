import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../appointments/presentation/booking_provider.dart';

/// Branded welcome card with the primary call to action.
class HomeHero extends StatelessWidget {
  const HomeHero({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: scheme.primary,
        borderRadius: BorderRadius.circular(AppSpacing.radius + 8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.homeWelcome(name),
            style: textTheme.headlineSmall?.copyWith(color: scheme.onPrimary),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            l10n.tagline,
            style: textTheme.bodyMedium?.copyWith(
              color: scheme.onPrimary.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          FilledButton.tonalIcon(
            style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
            icon: const Icon(Icons.event_available_outlined),
            onPressed: () {
              context.read<BookingProvider>().start();
              context.push('/booking');
            },
            label: Text(l10n.bookButton),
          ),
        ],
      ),
    );
  }
}
