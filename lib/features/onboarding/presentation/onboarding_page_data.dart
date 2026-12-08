import 'package:flutter/material.dart';

import '../../../core/localization/l10n_extension.dart';

class OnboardingPageData {
  const OnboardingPageData({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  static List<OnboardingPageData> of(AppLocalizations l10n) => [
        OnboardingPageData(
            icon: Icons.travel_explore,
            title: l10n.onboardingTitle1,
            body: l10n.onboardingBody1),
        OnboardingPageData(
            icon: Icons.fact_check_outlined,
            title: l10n.onboardingTitle2,
            body: l10n.onboardingBody2),
        OnboardingPageData(
            icon: Icons.location_on_outlined,
            title: l10n.onboardingTitle3,
            body: l10n.onboardingBody3),
        OnboardingPageData(
            icon: Icons.event_available_outlined,
            title: l10n.onboardingTitle4,
            body: l10n.onboardingBody4),
      ];
}
