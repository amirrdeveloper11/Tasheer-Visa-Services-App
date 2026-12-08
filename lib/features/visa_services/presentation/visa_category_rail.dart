import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../domain/visa_category.dart';
import 'visa_category_sheet.dart';
import 'visa_catalogue_provider.dart';
import 'visa_group_icons.dart';

/// Horizontally scrolling category cards (Visit, Transit, Work, ...).
class VisaCategoryRail extends StatelessWidget {
  const VisaCategoryRail({super.key});

  @override
  Widget build(BuildContext context) {
    final groups = context.read<VisaCatalogueProvider>().groups;
    return SizedBox(
      height: 132,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: groups.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.sm + 4),
        itemBuilder: (_, i) => _CategoryCard(group: groups[i]),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.group});

  final VisaCategoryGroup group;

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 132,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            builder: (_) => VisaCategorySheet(group: group),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusSmall + 4),
                  ),
                  child: Icon(visaGroupIcon(group.id),
                      color: scheme.onPrimaryContainer),
                ),
                const Spacer(),
                Text(group.name(lang),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall),
                Text(context.l10n.servicesCount(group.options.length),
                    style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
