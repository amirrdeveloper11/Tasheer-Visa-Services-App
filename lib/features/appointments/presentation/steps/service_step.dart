import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/demo_banner.dart';
import '../../../../core/widgets/selectable_tile.dart';
import '../../../visa_services/presentation/visa_catalogue_provider.dart';
import '../booking_provider.dart';

class ServiceStep extends StatelessWidget {
  const ServiceStep({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final groups = context.read<VisaCatalogueProvider>().groups;
    final booking = context.watch<BookingProvider>();
    final textTheme = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        DemoBanner(message: l10n.bookingAvailabilityWarning),
        for (final group in groups) ...[
          Padding(
            padding: const EdgeInsets.only(
                top: AppSpacing.lg, bottom: AppSpacing.sm),
            child: Text(group.name(lang), style: textTheme.titleMedium),
          ),
          for (final option in group.options)
            SelectableTile(
              title: option.name(lang),
              selected: booking.draft.serviceOptionId == option.id,
              onTap: () => booking.update((d) => d.serviceOptionId = option.id),
            ),
        ],
      ],
    );
  }
}
