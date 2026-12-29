import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio_web/app/router.dart';
import 'package:portfolio_web/model/experience.dart';
import 'package:portfolio_web/page/shell/page_scaffold.dart';
import 'package:portfolio_web/provider/portfolio_provider.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/util/icon_map.dart';
import 'package:portfolio_web/util/launcher.dart';
import 'package:portfolio_web/widget/app_button.dart';
import 'package:portfolio_web/widget/page_container.dart';
import 'package:portfolio_web/widget/reveal.dart';
import 'package:portfolio_web/widget/section_heading.dart';
import 'package:portfolio_web/widget/skills_board.dart';
import 'package:portfolio_web/widget/tech_chip.dart';
import 'package:portfolio_web/widget/todo_note.dart';
import 'package:provider/provider.dart';

class ResumePage extends StatelessWidget {
  const ResumePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PortfolioProvider>();
    if (!provider.isReady) return const SizedBox.shrink();
    final data = provider.data;
    final exp = data.experience;
    final gutter = Responsive.gutter(context);
    final gap = Responsive.sectionGap(context);
    final wide = Responsive.of(context) != DeviceSize.mobile;

    final edu = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Pendidikan', style: TextSource.h3(context)),
        const SizedBox(height: 16),
        for (final e in exp.education)
          _InfoCard(
            icon: Icons.school_outlined,
            title: e.degree,
            subtitle: e.school,
            meta: e.period,
          ),
        const SizedBox(height: 28),
        Text('Bahasa', style: TextSource.h3(context)),
        const SizedBox(height: 16),
        for (final l in exp.languages)
          _InfoCard(
            icon: Icons.translate_rounded,
            title: l.name,
            subtitle: l.level,
          ),
      ],
    );
    final extra = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Publikasi teknis', style: TextSource.h3(context)),
        const SizedBox(height: 16),
        _InfoCard(
          icon: Icons.menu_book_outlined,
          title: '${data.ebooks.totalParts} bagian e-book',
          subtitle: exp.publication,
          onTap: () => context.go(AppRoute.ebook),
        ),
        const SizedBox(height: 28),
        Text('Sertifikasi pilihan', style: TextSource.h3(context)),
        const SizedBox(height: 16),
        for (final c in data.certificates.featured)
          _InfoCard(
            icon: Icons.verified_outlined,
            title: c.title,
            subtitle: c.issuer,
          ),
        const SizedBox(height: 8),
        AppButton(
          label: 'Semua sertifikat',
          kind: ButtonKind.ghost,
          compact: true,
          trailingArrow: true,
          onTap: () => context.go(AppRoute.certificate),
        ),
      ],
    );

    return PageScaffold(
      slivers: [
        SliverToBoxAdapter(
          child: PageContainer(
            padding: EdgeInsets.fromLTRB(gutter, 48, gutter, 0),
            child: SectionHeading(
              large: true,
              label: 'Resume',
              title: 'Pengalaman kerja',
              subtitle: exp.context,
              trailing: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final l in data.profile.cvLinks)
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
          ),
        ),
        SliverToBoxAdapter(
          child: PageContainer(
            padding: EdgeInsets.fromLTRB(gutter, 40, gutter, 0),
            child: Column(
              children: [
                for (var i = 0; i < exp.positions.length; i++)
                  _TimelineItem(
                    position: exp.positions[i],
                    company: exp.company,
                    last: i == exp.positions.length - 1,
                    index: i,
                  ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: PageContainer(
            padding: EdgeInsets.fromLTRB(gutter, gap * 0.8, gutter, 0),
            child: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: Reveal(child: edu)),
                      const SizedBox(width: 48),
                      Expanded(
                        child: Reveal(
                          delay: const Duration(milliseconds: 120),
                          child: extra,
                        ),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Reveal(child: edu),
                      const SizedBox(height: 40),
                      Reveal(child: extra),
                    ],
                  ),
          ),
        ),
        SliverToBoxAdapter(
          child: PageContainer(
            padding: EdgeInsets.fromLTRB(gutter, gap * 0.8, gutter, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeading(
                  label: 'Skill',
                  title: 'Skill dan teknologi',
                ),
                const SizedBox(height: 28),
                SkillsBoard(skills: data.skills),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: PageContainer(
            child: Column(
              children: [
                TodoNote(
                  exp.education.isEmpty
                      ? const []
                      : const [
                          'Tanggal pendidikan (Jan 2018 – Okt 2021) belum dikonfirmasi.',
                        ],
                ),
                TodoNote(data.skills.todo),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({
    required this.position,
    required this.company,
    required this.last,
    required this.index,
  });
  final Position position;
  final String company;
  final bool last;
  final int index;

  @override
  Widget build(BuildContext context) {
    final p = position;
    final placement = p.isPlacement;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 36,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                if (!last)
                  Positioned(
                    top: 18,
                    bottom: 0,
                    child: RevealBuilder(
                      builder: (c, shown) => AnimatedContainer(
                        duration: Motion.d(
                          c,
                          const Duration(milliseconds: 1100),
                        ),
                        curve: Curves.easeOutCubic,
                        width: 2,
                        transform: Matrix4.diagonal3Values(1, shown ? 1 : 0, 1),
                        transformAlignment: Alignment.topCenter,
                        color: ColorSource.borderStrong,
                      ),
                    ),
                  ),
                Positioned(
                  top: 8,
                  child: RevealBuilder(
                    builder: (c, shown) => AnimatedScale(
                      duration: Motion.d(c, const Duration(milliseconds: 500)),
                      curve: Curves.easeOutBack,
                      scale: shown ? 1 : 0,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: ColorSource.bg,
                          border: Border.all(
                            color: p.current
                                ? ColorSource.accent
                                : (placement
                                      ? ColorSource.sky
                                      : ColorSource.textMuted),
                            width: 3,
                          ),
                        ),
                        child: p.current
                            ? Center(
                                child: Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: ColorSource.accent,
                                  ),
                                ),
                              )
                            : null,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Reveal(
              dx: 24,
              dy: 0,
              child: Padding(
                padding: EdgeInsets.only(bottom: last ? 0 : 28),
                child: Container(
                  padding: EdgeInsets.all(
                    Responsive.value(
                      context,
                      mobile: 20.0,
                      tablet: 26.0,
                      desktop: 32.0,
                    ),
                  ),
                  decoration: BoxDecoration(
                    color: ColorSource.surface,
                    borderRadius: BorderRadius.circular(RadiusSource.lg),
                    border: Border.all(
                      color: p.current
                          ? ColorSource.accent.withValues(alpha: 0.4)
                          : ColorSource.border,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          TechChip(
                            p.period,
                            style: p.current
                                ? ChipStyle.accent
                                : ChipStyle.outline,
                            small: true,
                          ),
                          if (placement)
                            const TechChip(
                              'Penempatan',
                              style: ChipStyle.outline,
                              small: true,
                            ),
                          if (p.current)
                            const TechChip(
                              'Saat ini',
                              style: ChipStyle.accent,
                              small: true,
                            ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(p.role, style: TextSource.h3(context)),
                      const SizedBox(height: 4),
                      Text(
                        p.subtitle.isNotEmpty ? p.subtitle : company,
                        style: TextSource.caption(color: ColorSource.accent),
                      ),
                      const SizedBox(height: 16),
                      for (final b in p.bullets)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 9,
                                  right: 12,
                                ),
                                child: Container(
                                  width: 5,
                                  height: 5,
                                  decoration: const BoxDecoration(
                                    color: ColorSource.accent,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  b,
                                  style: TextSource.bodyM(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.meta,
    this.onTap,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final String? meta;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: ColorSource.surface,
        borderRadius: BorderRadius.circular(RadiusSource.md),
        border: Border.all(color: ColorSource.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: ColorSource.accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: ColorSource.accent),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextSource.h4(context).copyWith(fontSize: 16),
                ),
                const SizedBox(height: 3),
                Text(subtitle, style: TextSource.small(context)),
                if (meta != null) ...[
                  const SizedBox(height: 4),
                  Text(meta!, style: TextSource.caption()),
                ],
              ],
            ),
          ),
        ],
      ),
    );
    return onTap == null
        ? card
        : InkWell(
            borderRadius: BorderRadius.circular(RadiusSource.md),
            onTap: onTap,
            child: card,
          );
  }
}
