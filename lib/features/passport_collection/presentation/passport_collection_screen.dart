import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import '../../../core/utils/field_messages.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../centers/presentation/centers_provider.dart';
import '../domain/passport_record.dart';
import 'passport_provider.dart';

String _statusLabel(AppLocalizations l, CollectionStatus s) => switch (s) {
      CollectionStatus.notReady => l.collectNotReady,
      CollectionStatus.ready => l.collectReady,
      CollectionStatus.collected => l.collectCollected,
    };

class PassportCollectionScreen extends StatelessWidget {
  const PassportCollectionScreen({super.key});

  Future<void> _confirm(BuildContext context, PassportRecord r) async {
    final l10n = context.l10n;
    final p = context.read<PassportProvider>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.menu_book_outlined, size: 32),
        title: Text(l10n.collectConfirmTitle),
        content: Text(l10n.collectConfirmBody),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.cancel)),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.collectConfirmAction)),
        ],
      ),
    );
    if (ok == true) await p.markCollected(r.applicationReference);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final p = context.watch<PassportProvider>();
    final centers = context.read<CentersProvider>();
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.passportTitle)),
      body: ResponsiveBody(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          children: [
            DemoBanner(message: l10n.passportDisclaimer),
            const SizedBox(height: AppSpacing.md),
            for (final r in p.records)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(r.applicationReference,
                            textDirection: TextDirection.ltr,
                            style: textTheme.titleMedium),
                        const SizedBox(height: AppSpacing.xs),
                        Chip(label: Text(_statusLabel(l10n, p.statusOf(r)))),
                        Text(centers.byId(r.centerId)?.name.resolve(lang) ??
                            r.centerId),
                        if (r.collectionDate != null)
                          Text(
                              '${l10n.collectionDate}: ${formatDate(context, r.collectionDate!)}'),
                        const SizedBox(height: AppSpacing.sm),
                        Text(r.instructions.resolve(lang)),
                        if (p.statusOf(r) == CollectionStatus.ready) ...[
                          const SizedBox(height: AppSpacing.md),
                          FilledButton(
                            onPressed: () => _confirm(context, r),
                            child: Text(l10n.collectConfirmAction),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
