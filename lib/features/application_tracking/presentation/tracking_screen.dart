import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import '../../../core/utils/field_messages.dart';
import '../../../core/widgets/demo_banner.dart';
import '../../../core/widgets/empty_state.dart';
import '../domain/tracking_record.dart';
import 'tracking_provider.dart';
import 'tracking_status_label.dart';

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _search() => context.read<TrackingProvider>().search(_controller.text);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.watch<TrackingProvider>();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.trackingTitle)),
      body: ResponsiveBody(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          children: [
            DemoBanner(message: l10n.trackingDisclaimer),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _controller,
              textDirection: TextDirection.ltr,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _search(),
              decoration: InputDecoration(
                labelText: l10n.trackingReferenceLabel,
                suffixIcon: IconButton(
                  tooltip: l10n.searchHint,
                  icon: const Icon(Icons.search),
                  onPressed: _search,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              children: [
                for (final r in p.samples)
                  ActionChip(
                    label: Text(r.reference),
                    onPressed: () {
                      _controller.text = r.reference;
                      _search();
                    },
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            if (p.result != null)
              _ResultCard(record: p.result!)
            else if (p.searched)
              SizedBox(
                height: 200,
                child: EmptyState(
                    icon: Icons.search_off, message: l10n.trackingNotFound),
              ),
          ],
        ),
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.record});

  final TrackingRecord record;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(record.service.resolve(lang), style: textTheme.titleLarge),
            Text(record.reference, textDirection: TextDirection.ltr),
            const SizedBox(height: AppSpacing.sm),
            Chip(label: Text(trackingStatusLabel(l10n, record.status))),
            Text(
                '${l10n.submittedOn}: ${formatDate(context, record.submittedAt)}'),
            Text(
                '${l10n.lastUpdate}: ${formatDate(context, record.lastUpdate)}'),
            const SizedBox(height: AppSpacing.sm),
            Text(record.instructions.resolve(lang)),
            const Divider(height: AppSpacing.lg),
            Text(l10n.timelineTitle, style: textTheme.titleMedium),
            for (final e in record.timeline)
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.radio_button_checked, size: 18),
                title: Text(e.note.resolve(lang)),
                subtitle: Text(formatDate(context, e.at)),
              ),
          ],
        ),
      ),
    );
  }
}
