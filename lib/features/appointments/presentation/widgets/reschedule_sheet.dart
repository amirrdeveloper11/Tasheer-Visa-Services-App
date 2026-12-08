import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../domain/booking.dart';
import '../../domain/demo_availability.dart';
import '../booking_provider.dart';
import 'slot_picker.dart';

/// Bottom sheet returning the new (date, slot) or null.
class RescheduleSheet extends StatefulWidget {
  const RescheduleSheet({super.key, required this.booking});

  final Booking booking;

  @override
  State<RescheduleSheet> createState() => _RescheduleSheetState();
}

class _RescheduleSheetState extends State<RescheduleSheet> {
  late DateTime _date;
  String? _slot;

  @override
  void initState() {
    super.initState();
    final p = context.read<BookingProvider>();
    final current = dateOnly(widget.booking.date);
    _date = p.isDateSelectable(current)
        ? current
        : p.availability.firstBookableDate(p.today, p.bookings) ?? current;
  }

  bool get _changed =>
      _slot != null &&
      !(dateOnly(_date) == dateOnly(widget.booking.date) &&
          _slot == widget.booking.slot);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Text(l10n.rescheduleTitle,
            style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: AppSpacing.sm),
        SlotPicker(
          date: _date,
          slot: _slot,
          onDate: (d) => setState(() {
            _date = d;
            _slot = null;
          }),
          onSlot: (s) => setState(() => _slot = s),
        ),
        const SizedBox(height: AppSpacing.md),
        FilledButton(
          onPressed: _changed
              ? () => Navigator.of(context).pop((_date, _slot!))
              : null,
          child: Text(l10n.rescheduleConfirm),
        ),
      ],
    );
  }
}
