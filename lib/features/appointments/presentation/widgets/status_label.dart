import 'package:flutter/material.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../domain/booking_enums.dart';

String bookingStatusLabel(AppLocalizations l, BookingStatus s) => switch (s) {
      BookingStatus.pending => l.statusPending,
      BookingStatus.confirmed => l.statusConfirmed,
      BookingStatus.cancelled => l.statusCancelled,
      BookingStatus.rescheduled => l.statusRescheduled,
      BookingStatus.completed => l.statusCompleted,
    };

class BookingStatusChip extends StatelessWidget {
  const BookingStatusChip({super.key, required this.status});

  final BookingStatus status;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bad = status == BookingStatus.cancelled;
    return Chip(
      label: Text(bookingStatusLabel(context.l10n, status)),
      backgroundColor: bad ? scheme.errorContainer : scheme.secondaryContainer,
      labelStyle: Theme.of(context).textTheme.labelSmall,
      visualDensity: VisualDensity.compact,
    );
  }
}
