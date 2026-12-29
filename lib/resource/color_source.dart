import 'package:flutter/material.dart';

/// Palet warna utama. Satu tema gelap (ink navy) dengan aksen oranye
/// (melanjutkan identitas portofolio lama) dan sky-blue sebagai aksen teknologi.
class ColorSource {
  ColorSource._();

  // Background
  static const Color bg = Color(0xFF0A0F1C);
  static const Color bgRaised = Color(0xFF0E1526);
  static const Color surface = Color(0xFF121A2D);
  static const Color surfaceHigh = Color(0xFF18223A);

  // Border
  static const Color border = Color(0x1FFFFFFF);
  static const Color borderStrong = Color(0x33FFFFFF);

  // Text
  static const Color textPrimary = Color(0xFFF1F4FA);
  static const Color textSecondary = Color(0xFFB3BDD1);
  static const Color textMuted = Color(0xFF7F8BA3);
  static const Color onAccent = Color(0xFF1A0E02);

  // Accent
  static const Color accent = Color(0xFFFF8A3D);
  static const Color accentDeep = Color(0xFFE8590C);
  static const Color sky = Color(0xFF4FC3F7);
  static const Color mint = Color(0xFF5EEAD4);
  static const Color warning = Color(0xFFFFD166);

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, accentDeep],
  );

  static const LinearGradient skyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [sky, Color(0xFF2B6CB0)],
  );

  /// Warna cover per jenjang proyek.
  static List<Color> tierGradient(String tier) {
    switch (tier) {
      case 'featured':
        return const [Color(0xFF2A1A3A), Color(0xFF3A1F1A)];
      case 'personal':
        return const [Color(0xFF14283A), Color(0xFF16323A)];
      default:
        return const [Color(0xFF1B2540), Color(0xFF172036)];
    }
  }
}
