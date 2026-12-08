import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../core/widgets/empty_state.dart';
import '../../appointments/presentation/booking_provider.dart';
import '../../appointments/presentation/widgets/fee_breakdown_card.dart';
import 'fees_provider.dart';

class FeesScreen extends StatelessWidget {
  const FeesScreen({super.key});

  Future<void> _pay(BuildContext context, String reference) async {
    final l10n = context.l10n;
    final fees = context.read<FeesProvider>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.payments_outlined, size: 32),
        title: Text(l10n.payDemoTitle),
        content: Text(l10n.payDemoBody),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.cancel)),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.payDemoAction)),
        ],
      ),
    );
    if (ok == true) await fees.simulatePayment(reference);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bookings = context.watch<BookingProvider>();
    final fees = context.watch<FeesProvider>();
    final items = bookings.bookings;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.feesTitle)),
      body: ResponsiveBody(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          children: [
            DemoBanner(message: l10n.extrasNote),
            const SizedBox(height: AppSpacing.sm),
            Text(l10n.officialFeesNote,
                style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: AppSpacing.md),
            if (items.isEmpty)
              SizedBox(
                height: 240,
                child: EmptyState(
                    icon: Icons.receipt_long_outlined, message: l10n.noFees),
              ),
            for (final b in items)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(b.reference,
                              textDirection: TextDirection.ltr,
                              style: Theme.of(context).textTheme.titleSmall),
                        ),
                        Chip(
                          label: Text(fees.isPaid(b.reference)
                              ? l10n.paymentPaid
                              : l10n.paymentUnpaid),
                        ),
                      ],
                    ),
                    FeeBreakdownCard(breakdown: bookings.feeFor(b)),
                    if (!fees.isPaid(b.reference))
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.sm),
                        child: OutlinedButton(
                          onPressed: () => _pay(context, b.reference),
                          child: Text(l10n.payDemoAction),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
