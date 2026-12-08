import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/utils/field_messages.dart';
import '../../../../core/widgets/info_row.dart';
import '../../../additional_services/domain/additional_services_repository.dart';
import '../../../centers/presentation/centers_provider.dart';
import '../../../visa_services/presentation/visa_catalogue_provider.dart';
import '../../domain/booking_snapshot.dart';
import 'enum_labels.dart';

/// Localized key/value summary of a booking (draft or saved).
class BookingSummary extends StatelessWidget {
  const BookingSummary({super.key, required this.snapshot});

  final BookingSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final service = context
        .read<VisaCatalogueProvider>()
        .optionById(snapshot.serviceOptionId)
        ?.name(lang);
    final center = context
        .read<CentersProvider>()
        .byId(snapshot.centerId)
        ?.name
        .resolve(lang);
    final extras = context
        .read<AdditionalServicesRepository>()
        .getServices()
        .where((e) => snapshot.additionalServiceIds.contains(e.id))
        .map((e) => e.name.resolve(lang))
        .toList();
    final s = snapshot.sponsor;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InfoRow(
            label: l10n.serviceLabel,
            value: service ?? snapshot.serviceOptionId),
        InfoRow(label: l10n.centerLabel, value: center ?? snapshot.centerId),
        InfoRow(
            label: l10n.dateLabel, value: formatDate(context, snapshot.date)),
        InfoRow(label: l10n.timeLabel, value: snapshot.slot),
        InfoRow(
            label: l10n.categoryLabel,
            value: categoryLabel(l10n, snapshot.category)),
        if (!s.isEmpty)
          InfoRow(
            label: l10n.sponsorLabel,
            value: [
              s.name,
              s.idNumber,
              s.invitationNumber,
              s.authorizationReference
            ].where((v) => v.trim().isNotEmpty).join(' · '),
          ),
        InfoRow(
          label: l10n.applicantsLabel,
          value: snapshot.applicants.map((a) => a.fullName).join('\n'),
        ),
        InfoRow(
          label: l10n.extrasLabel,
          value: extras.isEmpty ? l10n.noneLabel : extras.join('، '),
        ),
      ],
    );
  }
}
