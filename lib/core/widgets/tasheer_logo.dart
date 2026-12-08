import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';

enum LogoVariant { dark, light }

/// The only place the Tasheer logo is rendered.
///
/// Uses the supplied official image `assets/images/tasheer_logo.png` (blue on
/// white). On dark backgrounds the [LogoVariant.light] variant places the
/// unmodified logo on a white rounded badge rather than recoloring it. If the
/// asset were ever missing, a plain text wordmark is shown.
class TasheerLogo extends StatelessWidget {
  const TasheerLogo({
    super.key,
    this.height = 32,
    this.variant = LogoVariant.dark,
  });

  final double height;
  final LogoVariant variant;

  static const String assetPath = 'assets/images/tasheer_logo.png';

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      assetPath,
      height: height,
      fit: BoxFit.contain,
      semanticLabel: 'Tasheer',
      errorBuilder: (_, __, ___) => const _Wordmark(),
    );
    if (variant == LogoVariant.dark) return image;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: height * 0.4,
        vertical: height * 0.25,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
      ),
      child: image,
    );
  }
}

class _Wordmark extends StatelessWidget {
  const _Wordmark();

  @override
  Widget build(BuildContext context) => const Text(
        'TASHEER',
        style: TextStyle(
          fontWeight: FontWeight.w800,
          letterSpacing: 1.5,
          color: AppColors.corporateBlue,
        ),
      );
}
