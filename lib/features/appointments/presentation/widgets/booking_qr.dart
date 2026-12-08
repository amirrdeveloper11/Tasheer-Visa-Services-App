import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';

/// Reference + QR. The QR encodes only the local demo reference.
class BookingQr extends StatelessWidget {
  const BookingQr({super.key, required this.reference});

  final String reference;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Text(l10n.bookingReference, style: textTheme.labelLarge),
        SelectableText(reference,
            textDirection: TextDirection.ltr, style: textTheme.titleMedium),
        const SizedBox(height: AppSpacing.md),
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppSpacing.radius),
          ),
          child: QrImageView(
            data: reference,
            size: 180,
            semanticsLabel: reference,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(l10n.qrNote,
            style: textTheme.bodySmall, textAlign: TextAlign.center),
      ],
    );
  }
}
