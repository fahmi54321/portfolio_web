import 'package:flutter/material.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/widget/pressable.dart';

enum ButtonKind { primary, secondary, ghost }

/// Tombol dengan micro-interaction: terangkat saat hover, ikon panah bergeser,
/// dan menyusut sedikit saat ditekan.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.kind = ButtonKind.primary,
    this.trailingArrow = false,
    this.compact = false,
  });

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final ButtonKind kind;
  final bool trailingArrow;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final reduce = Motion.reduce(context);
    final fg = kind == ButtonKind.primary
        ? ColorSource.onAccent
        : ColorSource.textPrimary;
    return Pressable(
      onTap: onTap,
      borderRadius: RadiusSource.full,
      builder: (context, active, pressed) {
        final lift = (active && !reduce) ? -2.0 : 0.0;
        return AnimatedScale(
          duration: Motion.fast,
          scale: pressed && !reduce ? 0.97 : 1,
          child: AnimatedContainer(
            duration: Motion.base,
            curve: Motion.out,
            transform: Matrix4.translationValues(0, lift, 0),
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 16 : 24,
              vertical: compact ? 10 : 15,
            ),
            decoration: BoxDecoration(
              gradient: kind == ButtonKind.primary
                  ? ColorSource.accentGradient
                  : null,
              color: switch (kind) {
                ButtonKind.primary => null,
                ButtonKind.secondary =>
                  active
                      ? Colors.white.withValues(alpha: 0.1)
                      : Colors.white.withValues(alpha: 0.04),
                ButtonKind.ghost =>
                  active
                      ? Colors.white.withValues(alpha: 0.06)
                      : Colors.transparent,
              },
              border: kind == ButtonKind.primary
                  ? null
                  : Border.all(
                      color: active
                          ? ColorSource.borderStrong
                          : ColorSource.border,
                    ),
              borderRadius: BorderRadius.circular(RadiusSource.full),
              boxShadow: kind == ButtonKind.primary
                  ? [
                      BoxShadow(
                        color: ColorSource.accent.withValues(
                          alpha: active ? 0.45 : 0.22,
                        ),
                        blurRadius: active ? 28 : 16,
                        offset: const Offset(0, 8),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 18, color: fg),
                  const SizedBox(width: 8),
                ],
                Text(label, style: TextSource.button().copyWith(color: fg)),
                if (trailingArrow) ...[
                  const SizedBox(width: 8),
                  AnimatedSlide(
                    duration: Motion.base,
                    curve: Motion.out,
                    offset: Offset(active && !reduce ? 0.3 : 0, 0),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      size: 18,
                      color: fg,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Ikon sosial bundar: mengisi gradien saat hover dan ikon naik sedikit.
class SocialIconButton extends StatelessWidget {
  const SocialIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.size = 46,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    final reduce = Motion.reduce(context);
    return Tooltip(
      message: tooltip,
      child: Pressable(
        onTap: onTap,
        borderRadius: size,
        semanticLabel: tooltip,
        builder: (context, active, pressed) => AnimatedContainer(
          duration: Motion.base,
          curve: Motion.out,
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: active ? ColorSource.accentGradient : null,
            color: active ? null : Colors.white.withValues(alpha: 0.05),
            border: Border.all(
              color: active ? Colors.transparent : ColorSource.border,
            ),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: ColorSource.accent.withValues(alpha: 0.4),
                      blurRadius: 18,
                    ),
                  ]
                : null,
          ),
          child: AnimatedSlide(
            duration: Motion.base,
            curve: Motion.out,
            offset: Offset(0, active && !reduce ? -0.08 : 0),
            child: Icon(
              icon,
              size: size * 0.43,
              color: active ? ColorSource.onAccent : ColorSource.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
