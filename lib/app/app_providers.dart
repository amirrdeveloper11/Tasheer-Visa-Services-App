import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/services/demo_data_reset_service.dart';
import '../features/additional_services/data/additional_services_local_data_source.dart';
import '../features/additional_services/domain/additional_services_repository.dart';
import '../features/appointments/data/bookings_local_repository.dart';
import '../features/appointments/domain/fee_calculator.dart';
import '../features/appointments/presentation/booking_provider.dart';
import '../features/application_tracking/data/tracking_local_data_source.dart';
import '../features/application_tracking/presentation/tracking_provider.dart';
import '../features/centers/data/centers_local_data_source.dart';
import '../features/centers/data/centers_repository_impl.dart';
import '../features/centers/presentation/centers_provider.dart';
import '../features/fees/presentation/fees_provider.dart';
import '../features/notifications/presentation/notifications_provider.dart';
import '../features/onboarding/presentation/onboarding_provider.dart';
import '../features/passport_collection/presentation/passport_provider.dart';
import '../features/profile/presentation/profile_provider.dart';
import '../features/settings/presentation/settings_provider.dart';
import '../features/visa_inquiry/presentation/inquiry_provider.dart';
import '../features/visa_requirements/data/requirements_local_data_source.dart';
import '../features/visa_requirements/data/requirements_repository_impl.dart';
import '../features/visa_requirements/presentation/requirements_provider.dart';
import '../features/visa_services/data/visa_catalogue_local_data_source.dart';
import '../features/visa_services/data/visa_catalogue_repository_impl.dart';
import '../features/visa_services/presentation/visa_catalogue_provider.dart';

/// Composition root. Builds every provider exactly once and wires
/// data sources -> repositories -> providers (no backend anywhere).
class AppProviders extends StatefulWidget {
  const AppProviders({super.key, required this.prefs, required this.child});

  final SharedPreferences prefs;
  final Widget child;

  @override
  State<AppProviders> createState() => _AppProvidersState();
}

class _AppProvidersState extends State<AppProviders> {
  late final SettingsProvider _settings = SettingsProvider(widget.prefs);
  late final OnboardingProvider _onboarding = OnboardingProvider(widget.prefs);
  late final ProfileProvider _profile = ProfileProvider(widget.prefs);
  late final NotificationsProvider _notifications =
      NotificationsProvider(widget.prefs);
  late final CentersProvider _centers =
      CentersProvider(const CentersRepositoryImpl(CentersLocalDataSource()));
  late final RequirementsProvider _requirements = RequirementsProvider(
    const RequirementsRepositoryImpl(RequirementsLocalDataSource()),
    widget.prefs,
  );
  late final VisaCatalogueProvider _catalogue = VisaCatalogueProvider(
    const VisaCatalogueRepositoryImpl(VisaCatalogueLocalDataSource()),
  );
  static const AdditionalServicesRepository _extras =
      AdditionalServicesLocalDataSource();
  late final BookingProvider _booking = BookingProvider(
    repository: BookingsLocalRepository(widget.prefs),
    fees: FeeCalculator(_extras.getServices()),
    onEvent: _notifications.onBookingEvent,
  );
  late final TrackingProvider _tracking =
      TrackingProvider(const TrackingLocalDataSource());
  late final PassportProvider _passport = PassportProvider(widget.prefs);
  late final InquiryProvider _inquiry = InquiryProvider(widget.prefs);
  late final FeesProvider _fees = FeesProvider(widget.prefs);
  late final DemoDataResetService _reset = DemoDataResetService(widget.prefs, [
    _settings.resetToDefaults,
    _onboarding.reset,
    _profile.resetToDefaults,
    _notifications.resetToDefaults,
    _requirements.resetToDefaults,
    _booking.resetToDefaults,
    _passport.resetToDefaults,
    _inquiry.resetToDefaults,
    _fees.resetToDefaults,
    () async => _tracking.clear(),
  ]);

  @override
  void dispose() {
    for (final p in [
      _settings,
      _onboarding,
      _profile,
      _notifications,
      _centers,
      _requirements,
      _catalogue,
      _booking,
      _tracking,
      _passport,
      _inquiry,
      _fees,
    ]) {
      p.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _settings),
        ChangeNotifierProvider.value(value: _onboarding),
        ChangeNotifierProvider.value(value: _profile),
        ChangeNotifierProvider.value(value: _notifications),
        ChangeNotifierProvider.value(value: _centers),
        ChangeNotifierProvider.value(value: _requirements),
        ChangeNotifierProvider.value(value: _catalogue),
        ChangeNotifierProvider.value(value: _booking),
        ChangeNotifierProvider.value(value: _tracking),
        ChangeNotifierProvider.value(value: _passport),
        ChangeNotifierProvider.value(value: _inquiry),
        ChangeNotifierProvider.value(value: _fees),
        Provider<AdditionalServicesRepository>.value(value: _extras),
        Provider<DemoDataResetService>.value(value: _reset),
      ],
      child: widget.child,
    );
  }
}
