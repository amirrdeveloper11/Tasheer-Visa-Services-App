import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/demo_banner.dart';
import '../../../additional_services/domain/additional_services_repository.dart';
import '../booking_provider.dart';
import '../widgets/fee_breakdown_card.dart';

class ExtrasStep extends StatelessWidget {
  const ExtrasStep({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final services = context.read<AdditionalServicesRepository>().getServices();
    final p = context.watch<BookingProvider>();
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        DemoBanner(message: l10n.extrasNote),
        const SizedBox(height: AppSpacing.md),
        for (final s in services)
          Card(
            margin: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: CheckboxListTile(
              value: p.draft.additionalServiceIds.contains(s.id),
              title: Text(s.name.resolve(lang)),
              subtitle: Text(
                  '${l10n.demoUnits(s.demoFee)} · ${l10n.availabilityUnverified}'),
              onChanged: (v) => p.update((d) => v == true
                  ? d.additionalServiceIds.add(s.id)
                  : d.additionalServiceIds.remove(s.id)),
            ),
          ),
        const SizedBox(height: AppSpacing.sm),
        FeeBreakdownCard(breakdown: p.fee),
      ],
    );
  }
}
