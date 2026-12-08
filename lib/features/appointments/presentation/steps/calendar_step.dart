import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/demo_banner.dart';
import '../booking_provider.dart';
import '../widgets/slot_picker.dart';

class CalendarStep extends StatelessWidget {
  const CalendarStep({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.watch<BookingProvider>();
    final date = p.draft.date;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        DemoBanner(message: l10n.calendarNote),
        const SizedBox(height: AppSpacing.md),
        if (date == null)
          Text(l10n.noResults)
        else
          SlotPicker(
            date: date,
            slot: p.draft.slot,
            onDate: (d) => p.update((draft) {
              draft.date = d;
              draft.slot = null;
            }),
            onSlot: (s) => p.update((d) => d.slot = s),
          ),
      ],
    );
  }
}
