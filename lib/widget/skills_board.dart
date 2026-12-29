import 'package:flutter/material.dart';
import 'package:portfolio_web/model/skills.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/widget/reveal.dart';
import 'package:portfolio_web/widget/tech_chip.dart';

/// Tiga tingkat penguasaan (Utama / Pernah digunakan / Dasar) dengan gaya chip berbeda
/// agar teknologi dasar tidak terbaca setara dengan teknologi utama.
class SkillsBoard extends StatelessWidget {
  const SkillsBoard({super.key, required this.skills});
  final Skills skills;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth > 900;
        final core = _tierCard(
          context,
          skills.tier('core'),
          ChipStyle.solid,
          0,
        );
        final rest = Column(
          children: [
            _tierCard(context, skills.tier('used'), ChipStyle.outline, 1),
            const SizedBox(height: 20),
            _tierCard(context, skills.tier('basic'), ChipStyle.dashed, 2),
          ],
        );
        if (!wide) {
          return Column(children: [core, const SizedBox(height: 20), rest]);
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 6, child: core),
            const SizedBox(width: 20),
            Expanded(flex: 5, child: rest),
          ],
        );
      },
    );
  }

  Widget _tierCard(
    BuildContext context,
    SkillTier tier,
    ChipStyle style,
    int i,
  ) {
    final accent = tier.id == 'core';
    return Reveal(
      delay: Reveal.stagger(i, stepMs: 120),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: accent
              ? ColorSource.surface
              : ColorSource.surface.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(RadiusSource.lg),
          border: Border.all(
            color: accent
                ? ColorSource.accent.withValues(alpha: 0.35)
                : ColorSource.border,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: accent
                        ? ColorSource.accent
                        : (tier.id == 'used'
                              ? ColorSource.sky
                              : ColorSource.textMuted),
                  ),
                ),
                const SizedBox(width: 10),
                Text(tier.title, style: TextSource.h4(context)),
              ],
            ),
            const SizedBox(height: 4),
            Text(tier.caption, style: TextSource.caption()),
            const SizedBox(height: 18),
            for (final g in tier.groups) ...[
              if (g.name.isNotEmpty) ...[
                Text(
                  g.name,
                  style: TextSource.caption(color: ColorSource.textSecondary),
                ),
                const SizedBox(height: 8),
              ],
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final it in g.items) TechChip(it, style: style),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ],
        ),
      ),
    );
  }
}
