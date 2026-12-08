import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import 'curved_header.dart';

/// Compact curved header used at the top of every main tab; it continues the
/// shell's same-colored app bar.
class TabHero extends StatelessWidget {
  const TabHero({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final top = MediaQuery.paddingOf(context).top + AppSpacing.sm;
    return SizedBox(
      width: double.infinity,
      child: CurvedHeader(
        curve: 22,
        padding: EdgeInsetsDirectional.fromSTEB(
            AppSpacing.lg, top, AppSpacing.lg, 48),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: textTheme.headlineSmall?.copyWith(color: Colors.white)),
            const SizedBox(height: AppSpacing.xs),
            Text(subtitle,
                style: textTheme.bodyMedium
                    ?.copyWith(color: Colors.white.withValues(alpha: 0.85))),
          ],
        ),
      ),
    );
  }
}
