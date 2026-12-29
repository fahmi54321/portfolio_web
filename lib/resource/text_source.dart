import 'package:flutter/material.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';

/// Tipografi: Space Grotesk untuk judul, Inter untuk teks isi (keduanya
/// dibundel di assets/fonts agar tidak bergantung pada CDN).
class TextSource {
  TextSource._();

  static TextStyle _heading(
    double size, {
    double h = 1.1,
    double ls = -0.5,
    double wght = 700,
    Color? color,
  }) => TextStyle(
    fontFamily: 'SpaceGrotesk',
    fontSize: size,
    height: h,
    letterSpacing: ls,
    fontWeight: FontWeight.values[((wght / 100).round() - 1).clamp(0, 8)],
    fontVariations: [FontVariation('wght', wght)],
    color: color ?? ColorSource.textPrimary,
  );

  static TextStyle body(
    double size, {
    Color? color,
    double h = 1.65,
    double wght = 400,
    double ls = 0,
  }) => TextStyle(
    fontFamily: 'Inter',
    fontSize: size,
    height: h,
    letterSpacing: ls,
    fontWeight: FontWeight.values[((wght / 100).round() - 1).clamp(0, 8)],
    fontVariations: [FontVariation('wght', wght)],
    color: color ?? ColorSource.textSecondary,
  );

  static TextStyle display(BuildContext c) =>
      _heading(Responsive.fluid(c, 40, 84), h: 1.02, ls: -2);
  static TextStyle h1(BuildContext c) =>
      _heading(Responsive.fluid(c, 32, 56), h: 1.06, ls: -1.5);
  static TextStyle h2(BuildContext c) =>
      _heading(Responsive.fluid(c, 26, 40), ls: -1);
  static TextStyle h3(BuildContext c) =>
      _heading(Responsive.fluid(c, 20, 26), h: 1.2, ls: -0.4);
  static TextStyle h4(BuildContext c) =>
      _heading(Responsive.fluid(c, 17, 19), h: 1.25, ls: -0.2, wght: 600);

  static TextStyle lead(BuildContext c) =>
      body(Responsive.fluid(c, 16, 19), h: 1.7);
  static TextStyle bodyM(BuildContext c) => body(Responsive.fluid(c, 14.5, 16));
  static TextStyle small(BuildContext c) => body(13, h: 1.5);
  static TextStyle caption({Color? color}) => body(
    12,
    color: color ?? ColorSource.textMuted,
    h: 1.4,
    wght: 500,
    ls: 0.2,
  );
  static TextStyle label({Color? color}) => _heading(
    12,
    h: 1.2,
    ls: 1.6,
    wght: 600,
    color: color ?? ColorSource.accent,
  );
  static TextStyle button() => _heading(14.5, h: 1.2, ls: 0.1, wght: 600);
  static TextStyle nav() =>
      body(14, wght: 500, h: 1.2, color: ColorSource.textPrimary);
}
