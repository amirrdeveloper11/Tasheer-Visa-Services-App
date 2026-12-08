import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/localization/l10n_extension.dart';
import '../features/appointments/presentation/appointment_detail_screen.dart';
import '../features/appointments/presentation/appointments_screen.dart';
import '../features/appointments/presentation/booking_wizard_screen.dart';
import '../features/application_tracking/presentation/tracking_screen.dart';
import '../features/centers/presentation/center_detail_screen.dart';
import '../features/fees/presentation/fees_screen.dart';
import '../features/home/presentation/home_shell.dart';
import '../features/notifications/presentation/notifications_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/passport_collection/presentation/passport_collection_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/splash/presentation/splash_screen.dart';
import '../features/visa_inquiry/presentation/inquiry_screen.dart';
import '../features/visa_requirements/presentation/requirement_detail_screen.dart';
import '../features/visa_services/presentation/visa_detail_screen.dart';

/// All navigation is declared here.
abstract final class AppRouter {
  static GoRouter create() => GoRouter(
        initialLocation: '/',
        errorBuilder: (context, state) => Scaffold(
          appBar: AppBar(),
          body: Center(child: Text(context.l10n.noResults)),
        ),
        routes: [
          GoRoute(path: '/', builder: (_, __) => const SplashScreen()),
          GoRoute(
              path: '/onboarding',
              builder: (_, __) => const OnboardingScreen()),
          GoRoute(path: '/home', builder: (_, __) => const HomeShell()),
          GoRoute(
              path: '/booking',
              builder: (_, __) => const BookingWizardScreen()),
          GoRoute(
            path: '/appointments',
            builder: (_, __) => const _AppointmentsPage(),
          ),
          GoRoute(
            path: '/appointments/:ref',
            builder: (_, s) =>
                AppointmentDetailScreen(reference: s.pathParameters['ref']!),
          ),
          GoRoute(
            path: '/visa/:id',
            builder: (_, s) =>
                VisaDetailScreen(optionId: s.pathParameters['id']!),
          ),
          GoRoute(
            path: '/centers/:id',
            builder: (_, s) =>
                CenterDetailScreen(centerId: s.pathParameters['id']!),
          ),
          GoRoute(
            path: '/requirements/:id',
            builder: (_, s) =>
                RequirementDetailScreen(setId: s.pathParameters['id']!),
          ),
          GoRoute(
              path: '/tracking', builder: (_, __) => const TrackingScreen()),
          GoRoute(path: '/inquiry', builder: (_, __) => const InquiryScreen()),
          GoRoute(
              path: '/passport',
              builder: (_, __) => const PassportCollectionScreen()),
          GoRoute(path: '/fees', builder: (_, __) => const FeesScreen()),
          GoRoute(
              path: '/notifications',
              builder: (_, __) => const NotificationsScreen()),
          GoRoute(path: '/settings', builder: (_, __) => const _SettingsPage()),
        ],
      );
}

class _SettingsPage extends StatelessWidget {
  const _SettingsPage();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(context.l10n.navSettings)),
        body: const SettingsScreen(),
      );
}

class _AppointmentsPage extends StatelessWidget {
  const _AppointmentsPage();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(context.l10n.navAppointments)),
        body: const AppointmentsScreen(showHero: false),
      );
}
