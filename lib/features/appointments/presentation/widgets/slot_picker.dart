import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../booking_provider.dart';

/// Date + time-slot selection over simulated availability.
/// Used by the booking wizard and by rescheduling.
class SlotPicker extends StatelessWidget {
  const SlotPicker({
    super.key,
    required this.date,
    required this.slot,
    required this.onDate,
    required this.onSlot,
  });

  final DateTime date;
  final String? slot;
  final ValueChanged<DateTime> onDate;
  final ValueChanged<String> onSlot;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.watch<BookingProvider>();
    final today = p.today;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CalendarDatePicker(
          initialDate: date,
          firstDate: today.add(const Duration(days: 1)),
          lastDate: today.add(Duration(days: p.availability.horizonDays)),
          selectableDayPredicate: p.isDateSelectable,
          onDateChanged: onDate,
        ),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final s in p.availability.slotTimes)
              _SlotChip(
                slot: s,
                seats: p.seatsLeft(date, s),
                selected: slot == s,
                onSelected: () => onSlot(s),
              ),
          ],
        ),
        if (slot == null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.sm),
            child: Text(l10n.noSlotSelected,
                style: Theme.of(context).textTheme.bodySmall),
          ),
      ],
    );
  }
}

class _SlotChip extends StatelessWidget {
  const _SlotChip({
    required this.slot,
    required this.seats,
    required this.selected,
    required this.onSelected,
  });

  final String slot;
  final int seats;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final status =
        seats == 0 ? l10n.slotFullyBooked : l10n.slotSeatsLeft(seats);
    return ChoiceChip(
      label: Text('$slot · $status'),
      selected: selected,
      onSelected: seats == 0 ? null : (_) => onSelected(),
    );
  }
}
