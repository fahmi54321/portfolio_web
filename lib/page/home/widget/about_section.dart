import 'package:flutter/material.dart';
import 'package:portfolio_web/data/portfolio_data.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/util/icon_map.dart';
import 'package:portfolio_web/util/launcher.dart';
import 'package:portfolio_web/widget/app_button.dart';
import 'package:portfolio_web/widget/app_image.dart';
import 'package:portfolio_web/widget/page_container.dart';
import 'package:portfolio_web/widget/pressable.dart';
import 'package:portfolio_web/widget/reveal.dart';
import 'package:portfolio_web/widget/section_heading.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key, required this.data});
  final PortfolioData data;

  @override
  Widget build(BuildContext context) {
    final p = data.profile;
    final wide = Responsive.of(context) != DeviceSize.mobile;
    final photo = Reveal(
      child: _PhotoCard(path: p.photo, name: p.name),
    );
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          label: context.s.aboutLabel,
          title: context.s.aboutTitle,
        ),
        const SizedBox(height: 24),
        for (var i = 0; i < p.about.length; i++)
          Reveal(
            delay: Reveal.stagger(i + 2),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(p.about[i], style: TextSource.lead(context)),
            ),
          ),
        const SizedBox(height: 8),
        Reveal(
          delay: const Duration(milliseconds: 400),
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final l in p.cvLinks)
                AppButton(
                  label: l.label,
                  icon: iconForLink(l.type),
                  kind: ButtonKind.secondary,
                  compact: true,
                  onTap: () => openUrl(l.url),
                ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        Reveal(
          delay: const Duration(milliseconds: 450),
          child: _ContactList(data: data),
        ),
      ],
    );

    return PageContainer(
      padding: EdgeInsets.fromLTRB(
        Responsive.gutter(context),
        Responsive.sectionGap(context),
        Responsive.gutter(context),
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          wide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: Responsive.isDesktop(context) ? 380 : 280,
                      child: photo,
                    ),
                    SizedBox(width: Responsive.isDesktop(context) ? 64 : 36),
                    Expanded(child: text),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(child: SizedBox(width: 280, child: photo)),
                    const SizedBox(height: 36),
                    text,
                  ],
                ),
          SizedBox(height: Responsive.sectionGap(context) * 0.7),
          SectionHeading(
            label: context.s.whatLabel,
            title: context.s.whatTitle,
          ),
          const SizedBox(height: 32),
          LayoutBuilder(
            builder: (context, c) {
              final cols = c.maxWidth > 900 ? 3 : 1;
              final w = (c.maxWidth - (cols - 1) * 20) / cols;
              return Wrap(
                spacing: 20,
                runSpacing: 20,
                children: [
                  for (var i = 0; i < p.whatIDo.length; i++)
                    SizedBox(
                      width: w,
                      child: Reveal(
                        delay: Reveal.stagger(i, stepMs: 120),
                        child: _OfferCard(item: p.whatIDo[i], index: i),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          Reveal(child: _LearningNote(text: p.learning)),
        ],
      ),
    );
  }
}

class _PhotoCard extends StatelessWidget {
  const _PhotoCard({required this.path, required this.name});
  final String path;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      borderRadius: 28,
      cursor: SystemMouseCursors.basic,
      builder: (context, hover, _) => AnimatedContainer(
        duration: Motion.slow,
        curve: Motion.out,
        transform: Matrix4.identity()
          ..rotateZ(hover && !Motion.reduce(context) ? -0.015 : 0),
        transformAlignment: Alignment.center,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: Transform.translate(
                offset: const Offset(14, 14),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: ColorSource.accentGradient,
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: AspectRatio(
                aspectRatio: 0.78,
                child: Semantics(
                  label: context.s.photoOf(name),
                  image: true,
                  child: AppImage(
                    path,
                    alignment: Alignment.topCenter,
                    cacheWidth: 760,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactList extends StatelessWidget {
  const _ContactList({required this.data});
  final PortfolioData data;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 28,
      runSpacing: 10,
      children: [
        for (final c in data.profile.contacts)
          Pressable(
            onTap: () => openUrl(c.url),
            borderRadius: 8,
            builder: (context, hover, _) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  iconFromName(c.icon),
                  size: 18,
                  color: hover ? ColorSource.accent : ColorSource.textMuted,
                ),
                const SizedBox(width: 8),
                Text(
                  c.value,
                  style: TextSource.small(context).copyWith(
                    color: hover
                        ? ColorSource.accent
                        : ColorSource.textSecondary,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _OfferCard extends StatelessWidget {
  const _OfferCard({required this.item, required this.index});
  final dynamic item;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      borderRadius: RadiusSource.lg,
      cursor: SystemMouseCursors.basic,
      builder: (context, hover, _) => AnimatedContainer(
        duration: Motion.base,
        curve: Motion.out,
        padding: const EdgeInsets.all(28),
        transform: Matrix4.translationValues(
          0,
          hover && !Motion.reduce(context) ? -5 : 0,
          0,
        ),
        decoration: BoxDecoration(
          color: hover ? ColorSource.surfaceHigh : ColorSource.surface,
          borderRadius: BorderRadius.circular(RadiusSource.lg),
          border: Border.all(
            color: hover
                ? ColorSource.accent.withValues(alpha: 0.5)
                : ColorSource.border,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: Motion.base,
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                gradient: hover ? ColorSource.accentGradient : null,
                color: hover
                    ? null
                    : ColorSource.accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                iconFromName(item.icon as String),
                color: hover ? ColorSource.onAccent : ColorSource.accent,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              item.title as String,
              style: TextSource.h3(context).copyWith(fontSize: 20),
            ),
            const SizedBox(height: 10),
            Text(item.text as String, style: TextSource.bodyM(context)),
          ],
        ),
      ),
    );
  }
}

class _LearningNote extends StatelessWidget {
  const _LearningNote({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    decoration: BoxDecoration(
      color: ColorSource.sky.withValues(alpha: 0.06),
      borderRadius: BorderRadius.circular(RadiusSource.md),
      border: Border.all(color: ColorSource.sky.withValues(alpha: 0.25)),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.school_outlined, color: ColorSource.sky, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: context.s.learningNow,
                  style: TextSource.small(context).copyWith(
                    color: ColorSource.sky,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(text: text, style: TextSource.small(context)),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
