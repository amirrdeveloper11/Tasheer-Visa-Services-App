import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/field_messages.dart';
import '../../../centers/presentation/centers_provider.dart';
import '../../../visa_services/presentation/visa_catalogue_provider.dart';
import '../../domain/booking.dart';
import 'status_label.dart';

/// Date tile + service, time/center, reference and status.
class AppointmentCard extends StatelessWidget {
  const AppointmentCard(
      {super.key, required this.booking, required this.onTap});

  final Booking booking;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    final service = context
        .read<VisaCatalogueProvider>()
        .optionById(booking.serviceOptionId)
        ?.name(lang);
    final center = context
        .read<CentersProvider>()
        .byId(booking.centerId)
        ?.name
        .resolve(lang);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Container(
                width: 56,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius:
                      BorderRadius.circular(AppSpacing.radiusSmall + 4),
                ),
                child: Column(
                  children: [
                    Text(formatDay(context, booking.date),
                        style: textTheme.titleLarge
                            ?.copyWith(color: scheme.onPrimaryContainer)),
                    Text(formatMonth(context, booking.date),
                        style: textTheme.labelSmall
                            ?.copyWith(color: scheme.onPrimaryContainer)),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(service ?? booking.serviceOptionId,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall),
                    const SizedBox(height: 2),
                    Text('${booking.slot}${center == null ? '' : ' · $center'}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall),
                    Text(booking.reference,
                        textDirection: TextDirection.ltr,
                        style: textTheme.labelSmall
                            ?.copyWith(color: scheme.onSurfaceVariant)),
                  ],
                ),
              ),
              BookingStatusChip(status: booking.status),
            ],
          ),
        ),
      ),
    );
  }
}
