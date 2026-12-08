import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/demo_banner.dart';
import '../../domain/booking_snapshot.dart';
import '../booking_provider.dart';
import '../widgets/booking_summary.dart';
import '../widgets/booking_qr.dart';

class ConfirmationStep extends StatelessWidget {
  const ConfirmationStep({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final booking = context.watch<BookingProvider>().confirmed;
    if (booking == null) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Icon(Icons.check_circle, size: 64, color: scheme.primary),
        const SizedBox(height: AppSpacing.sm),
        Text(l10n.confirmedTitle,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: AppSpacing.md),
        DemoBanner(message: l10n.bookingDisclaimer),
        const SizedBox(height: AppSpacing.md),
        BookingQr(reference: booking.reference),
        const SizedBox(height: AppSpacing.md),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child:
                BookingSummary(snapshot: BookingSnapshot.fromBooking(booking)),
          ),
        ),
      ],
    );
  }
}
