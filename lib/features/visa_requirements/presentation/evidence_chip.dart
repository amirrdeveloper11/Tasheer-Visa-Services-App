import 'package:flutter/material.dart';

import '../../../core/localization/l10n_extension.dart';
import '../domain/requirement_set.dart';

class EvidenceChip extends StatelessWidget {
  const EvidenceChip({super.key, required this.level});

  final EvidenceLevel level;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final official = level == EvidenceLevel.officiallyPublished;
    final label = switch (level) {
      EvidenceLevel.officiallyPublished => l10n.evidenceOfficial,
      EvidenceLevel.formFieldOnly => l10n.evidenceFormField,
      EvidenceLevel.illustrativePreparation => l10n.evidenceIllustrative,
      EvidenceLevel.notPublished => l10n.evidenceConfirm,
    };
    return Chip(
      label: Text(label),
      backgroundColor:
          official ? scheme.secondaryContainer : scheme.surfaceContainerHighest,
      labelStyle: Theme.of(context).textTheme.labelSmall,
      visualDensity: VisualDensity.compact,
    );
  }
}
