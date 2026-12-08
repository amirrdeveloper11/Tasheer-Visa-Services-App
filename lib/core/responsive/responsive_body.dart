import 'package:flutter/material.dart';

import 'screen_class.dart';

/// Centers content and applies breakpoint-aware horizontal padding.
class ResponsiveBody extends StatelessWidget {
  const ResponsiveBody({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final screen = ScreenClass.of(context);
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: screen.maxContentWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screen.horizontalPadding),
          child: child,
        ),
      ),
    );
  }
}
