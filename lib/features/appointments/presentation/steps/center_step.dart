import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/selectable_tile.dart';
import '../../../centers/presentation/centers_provider.dart';
import '../booking_provider.dart';

class CenterStep extends StatelessWidget {
  const CenterStep({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    final centers = context.read<CentersProvider>().all;
    final booking = context.watch<BookingProvider>();
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Text(l10n.districtLevelOnly,
            style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: AppSpacing.md),
        for (final c in centers)
          SelectableTile(
            title: c.name.resolve(lang),
            subtitle: c.location(lang),
            selected: booking.draft.centerId == c.id,
            onTap: () => booking.update((d) => d.centerId = c.id),
          ),
      ],
    );
  }
}
