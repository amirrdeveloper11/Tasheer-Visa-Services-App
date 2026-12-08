import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Brand-blue header with a soft curved bottom edge and organic circles.
/// Symmetric, so it looks identical in LTR and RTL.
class CurvedHeader extends StatelessWidget {
  const CurvedHeader({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(20, 24, 20, 56),
    this.curve = 28,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double curve;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _BottomCurveClipper(curve),
      child: DecoratedBox(
        decoration: BoxDecoration(color: AppTheme.heroColor(context)),
        child: Stack(
          children: [
            const PositionedDirectional(
                end: -60, top: -70, child: _Blob(size: 220, alpha: 0.08)),
            const PositionedDirectional(
                start: -50, bottom: -90, child: _Blob(size: 190, alpha: 0.06)),
            const PositionedDirectional(
                end: 70, bottom: 10, child: _Blob(size: 70, alpha: 0.05)),
            Padding(padding: padding, child: child),
          ],
        ),
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({required this.size, required this.alpha});

  final double size;
  final double alpha;

  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withValues(alpha: alpha),
          ),
        ),
      );
}

class _BottomCurveClipper extends CustomClipper<Path> {
  const _BottomCurveClipper(this.curve);

  final double curve;

  @override
  Path getClip(Size size) {
    return Path()
      ..lineTo(0, size.height - curve)
      ..quadraticBezierTo(
          size.width / 2, size.height + curve, size.width, size.height - curve)
      ..lineTo(size.width, 0)
      ..close();
  }

  @override
  bool shouldReclip(_BottomCurveClipper old) => old.curve != curve;
}
