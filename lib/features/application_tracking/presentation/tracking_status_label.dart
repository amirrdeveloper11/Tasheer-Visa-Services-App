import '../../../core/localization/l10n_extension.dart';
import '../domain/tracking_record.dart';

String trackingStatusLabel(AppLocalizations l, TrackingStatus s) => switch (s) {
      TrackingStatus.submitted => l.trackSubmitted,
      TrackingStatus.underReview => l.trackUnderReview,
      TrackingStatus.infoRequired => l.trackInfoRequired,
      TrackingStatus.approved => l.trackApproved,
      TrackingStatus.readyForCollection => l.trackReady,
    };
