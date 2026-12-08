import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import '../localization/l10n_extension.dart';

/// Label/value row. A null [value] renders "Not publicly confirmed".
class InfoRow extends StatelessWidget {
  const InfoRow({super.key, required this.label, this.value});

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: textTheme.labelMedium
                  ?.copyWith(color: scheme.onSurfaceVariant)),
          const SizedBox(height: 2),
          if (value != null)
            Text(value!, style: textTheme.bodyLarge)
          else
            Text(
              context.l10n.notPubliclyConfirmed,
              style: textTheme.bodyLarge?.copyWith(
                fontStyle: FontStyle.italic,
                color: scheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
    );
  }
}
