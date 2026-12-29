import 'package:flutter/widgets.dart';

class RadiusSource {
  RadiusSource._();
  static const double sm = 8;
  static const double md = 14;
  static const double lg = 22;
  static const double xl = 32;
  static const double full = 999;
}

class Spacing {
  Spacing._();
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 40;
  static const double xxl = 64;
  static const double section = 96;
}

enum DeviceSize { mobile, tablet, desktop }

class Responsive {
  Responsive._();
  static const double maxContent = 1180;

  static DeviceSize of(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w < 700) return DeviceSize.mobile;
    if (w < 1100) return DeviceSize.tablet;
    return DeviceSize.desktop;
  }

  static bool isMobile(BuildContext c) => of(c) == DeviceSize.mobile;
  static bool isDesktop(BuildContext c) => of(c) == DeviceSize.desktop;

  /// Pilih nilai berdasarkan ukuran layar.
  static T value<T>(
    BuildContext c, {
    required T mobile,
    T? tablet,
    required T desktop,
  }) {
    switch (of(c)) {
      case DeviceSize.mobile:
        return mobile;
      case DeviceSize.tablet:
        return tablet ?? desktop;
      case DeviceSize.desktop:
        return desktop;
    }
  }

  /// Ukuran fluid: interpolasi linear antara lebar 360 dan 1280.
  static double fluid(BuildContext c, double min, double max) {
    final w = MediaQuery.sizeOf(c).width.clamp(360.0, 1280.0);
    return min + (max - min) * ((w - 360) / (1280 - 360));
  }

  static double gutter(BuildContext c) =>
      value(c, mobile: 20.0, tablet: 32.0, desktop: 48.0);
  static double sectionGap(BuildContext c) =>
      value(c, mobile: 64.0, tablet: 80.0, desktop: Spacing.section);
}
