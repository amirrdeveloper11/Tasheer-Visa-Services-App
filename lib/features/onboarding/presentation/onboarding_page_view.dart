import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/layered_icon_art.dart';
import 'onboarding_page_data.dart';

class OnboardingPageView extends StatelessWidget {
  const OnboardingPageView({super.key, required this.data});

  final OnboardingPageData data;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TweenAnimationBuilder<double>(
            key: ValueKey(data.icon),
            tween: Tween(begin: 0.85, end: 1),
            duration: const Duration(milliseconds: 450),
            curve: Curves.easeOutBack,
            builder: (_, v, child) => Transform.scale(scale: v, child: child),
            child: LayeredIconArt(icon: data.icon, size: 220),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(data.title,
              textAlign: TextAlign.center, style: textTheme.headlineSmall),
          const SizedBox(height: AppSpacing.md),
          Text(data.body,
              textAlign: TextAlign.center, style: textTheme.bodyLarge),
        ],
      ),
    );
  }
}
