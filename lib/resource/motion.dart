import 'package:flutter/material.dart';

class Motion {
  Motion._();
  static const Duration fast = Duration(milliseconds: 180);
  static const Duration base = Duration(milliseconds: 320);
  static const Duration slow = Duration(milliseconds: 650);
  static const Duration page = Duration(milliseconds: 420);

  static const Curve out = Curves.easeOutCubic;
  static const Curve emphasized = Cubic(0.2, 0.0, 0.0, 1.0);

  /// True bila pengguna meminta pengurangan gerak (prefers-reduced-motion).
  static bool reduce(BuildContext c) =>
      MediaQuery.maybeDisableAnimationsOf(c) ?? false;

  static Duration d(BuildContext c, Duration v) =>
      reduce(c) ? Duration.zero : v;
}
