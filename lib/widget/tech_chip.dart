import 'package:flutter/material.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/text_source.dart';

enum ChipStyle { solid, outline, dashed, accent }

class TechChip extends StatelessWidget {
  const TechChip(
    this.label, {
    super.key,
    this.style = ChipStyle.solid,
    this.small = false,
  });

  final String label;
  final ChipStyle style;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, border) = switch (style) {
      ChipStyle.solid => (
        Colors.white.withValues(alpha: 0.07),
        ColorSource.textPrimary,
        Colors.transparent,
      ),
      ChipStyle.outline => (
        Colors.transparent,
        ColorSource.textSecondary,
        ColorSource.borderStrong,
      ),
      ChipStyle.dashed => (
        Colors.transparent,
        ColorSource.textMuted,
        ColorSource.border,
      ),
      ChipStyle.accent => (
        ColorSource.accent.withValues(alpha: 0.12),
        ColorSource.accent,
        ColorSource.accent.withValues(alpha: 0.35),
      ),
    };
    final chip = Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 10 : 14,
        vertical: small ? 5 : 8,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(RadiusSource.full),
        border: Border.all(color: border),
      ),
      child: Text(
        label,
        style: TextSource.body(small ? 12 : 13.5, color: fg, h: 1.2, wght: 500),
      ),
    );
    return style == ChipStyle.dashed
        ? Opacity(opacity: 0.85, child: chip)
        : chip;
  }
}
