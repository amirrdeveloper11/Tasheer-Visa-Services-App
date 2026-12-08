import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../centers/presentation/center_card.dart';
import '../../centers/presentation/centers_provider.dart';

class HomeCenterCard extends StatelessWidget {
  const HomeCenterCard({super.key});

  @override
  Widget build(BuildContext context) {
    final centers = context.read<CentersProvider>().all;
    if (centers.isEmpty) return const SizedBox.shrink();
    final center = centers.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.nearestCenter,
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        CenterCard(
            center: center, onTap: () => context.push('/centers/${center.id}')),
      ],
    );
  }
}
