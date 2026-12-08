import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/selectable_tile.dart';
import '../../domain/booking_enums.dart';
import '../booking_provider.dart';
import '../widgets/enum_labels.dart';

class CategoryStep extends StatelessWidget {
  const CategoryStep({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.watch<BookingProvider>();
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Text(l10n.categoryNote, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: AppSpacing.md),
        for (final c in AppointmentCategory.values)
          SelectableTile(
            title: categoryLabel(l10n, c),
            selected: p.draft.category == c,
            onTap: () => p.update((d) => d.category = c),
          ),
      ],
    );
  }
}
