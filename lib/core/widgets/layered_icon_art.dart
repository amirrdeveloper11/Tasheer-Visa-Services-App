import 'package:flutter/material.dart';

/// Concentric circles around an icon: the shared "illustration" used by
/// onboarding and empty states.
class LayeredIconArt extends StatelessWidget {
  const LayeredIconArt({super.key, required this.icon, this.size = 140});

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _circle(size, scheme.primaryContainer.withValues(alpha: 0.45)),
          _circle(size * 0.76, scheme.primaryContainer.withValues(alpha: 0.8)),
          _circle(size * 0.52, scheme.primary),
          Icon(icon, size: size * 0.26, color: scheme.onPrimary),
        ],
      ),
    );
  }

  Widget _circle(double d, Color color) => Container(
        width: d,
        height: d,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      );
}
