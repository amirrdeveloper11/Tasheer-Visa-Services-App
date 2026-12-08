import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/demo_banner.dart';
import '../../domain/booking_snapshot.dart';
import '../booking_provider.dart';
import '../widgets/booking_summary.dart';
import '../widgets/fee_breakdown_card.dart';

class ReviewStep extends StatelessWidget {
  const ReviewStep({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.watch<BookingProvider>();
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        DemoBanner(message: l10n.bookingDisclaimer),
        const SizedBox(height: AppSpacing.md),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: BookingSummary(snapshot: BookingSnapshot.fromDraft(p.draft)),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        FeeBreakdownCard(breakdown: p.fee),
        const SizedBox(height: AppSpacing.sm),
        CheckboxListTile(
          value: p.draft.termsAccepted,
          onChanged: (v) => p.update((d) => d.termsAccepted = v ?? false),
          title: Text(l10n.reviewTerms),
          controlAffinity: ListTileControlAffinity.leading,
        ),
      ],
    );
  }
}
