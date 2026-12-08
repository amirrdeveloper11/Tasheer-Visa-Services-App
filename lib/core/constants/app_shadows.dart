import 'package:flutter/material.dart';

/// One soft elevation style, used sparingly on layered components.
abstract final class AppShadows {
  static List<BoxShadow> soft(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: dark ? 0.35 : 0.08),
        blurRadius: 18,
        offset: const Offset(0, 6),
      ),
    ];
  }
}
