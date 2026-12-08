import 'package:flutter/widgets.dart';

/// Breakpoints: <360, 360–599, 600–1023, 1024+.
enum ScreenClass {
  compact,
  small,
  medium,
  large;

  static ScreenClass fromWidth(double width) {
    if (width < 360) return compact;
    if (width < 600) return small;
    if (width < 1024) return medium;
    return large;
  }

  static ScreenClass of(BuildContext context) =>
      fromWidth(MediaQuery.sizeOf(context).width);

  double get horizontalPadding => switch (this) {
        compact => 12,
        small => 16,
        medium => 24,
        large => 32,
      };

  double get maxContentWidth => switch (this) {
        compact || small => double.infinity,
        medium => 720,
        large => 960,
      };
}
