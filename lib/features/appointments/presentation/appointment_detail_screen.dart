import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import '../../../core/utils/field_messages.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../core/widgets/empty_state.dart';
import '../domain/booking.dart';
import '../domain/booking_snapshot.dart';
import 'booking_provider.dart';
import 'widgets/booking_qr.dart';
import 'widgets/booking_summary.dart';
import 'widgets/fee_breakdown_card.dart';
import 'widgets/reschedule_sheet.dart';
import 'widgets/status_label.dart';

class AppointmentDetailScreen extends StatelessWidget {
  const AppointmentDetailScreen({super.key, required this.reference});

  final String reference;

  Future<void> _reschedule(BuildContext context, Booking b) async {
    final messenger = ScaffoldMessenger.of(context);
    final p = context.read<BookingProvider>();
    final l10n = context.l10n;
    final result = await showModalBottomSheet<(DateTime, String)>(
      context: context,
      isScrollControlled: true,
      builder: (_) => RescheduleSheet(booking: b),
    );
    if (result == null) return;
    try {
      await p.reschedule(b.reference, result.$1, result.$2);
      messenger.showSnackBar(SnackBar(content: Text(l10n.rescheduledMessage)));
    } on SlotUnavailableException {
      messenger
          .showSnackBar(SnackBar(content: Text(l10n.slotUnavailableError)));
    }
  }

  Future<void> _cancel(BuildContext context, Booking b) async {
    final l10n = context.l10n;
    final p = context.read<BookingProvider>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.event_busy_outlined, size: 32),
        title: Text(l10n.cancelAppointmentTitle),
        content: Text(l10n.cancelAppointmentBody),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.keep)),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.cancelAppointmentConfirm)),
        ],
      ),
    );
    if (ok == true) await p.cancel(b.reference);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.watch<BookingProvider>();
    final b = p.byReference(reference);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appointmentDetails)),
      body: b == null
          ? EmptyState(
              icon: Icons.event_busy, message: l10n.appointmentNotFound)
          : ResponsiveBody(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                children: [
                  DemoBanner(message: l10n.bookingDisclaimer),
                  const SizedBox(height: AppSpacing.md),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: BookingStatusChip(status: b.status),
                  ),
                  BookingQr(reference: b.reference),
                  const SizedBox(height: AppSpacing.md),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: BookingSummary(
                          snapshot: BookingSnapshot.fromBooking(b)),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  FeeBreakdownCard(breakdown: p.feeFor(b)),
                  const SizedBox(height: AppSpacing.md),
                  Text(l10n.historyTitle,
                      style: Theme.of(context).textTheme.titleMedium),
                  for (final h in b.history)
                    ListTile(
                      dense: true,
                      leading: const Icon(Icons.history),
                      title: Text(bookingStatusLabel(l10n, h.status)),
                      subtitle: Text(formatDate(context, h.at)),
                    ),
                  if (p.isUpcoming(b)) ...[
                    const SizedBox(height: AppSpacing.md),
                    FilledButton.icon(
                      icon: const Icon(Icons.edit_calendar_outlined),
                      onPressed: () => _reschedule(context, b),
                      label: Text(l10n.rescheduleTitle),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    OutlinedButton.icon(
                      icon: const Icon(Icons.cancel_outlined),
                      onPressed: () => _cancel(context, b),
                      label: Text(l10n.cancelAppointmentTitle),
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}
