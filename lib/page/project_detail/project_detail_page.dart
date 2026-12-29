import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio_web/app/router.dart';
import 'package:portfolio_web/model/project.dart';
import 'package:portfolio_web/page/not_found_page.dart';
import 'package:portfolio_web/page/portfolio/widget/project_cover.dart';
import 'package:portfolio_web/page/project_detail/widget/project_gallery.dart';
import 'package:portfolio_web/page/project_detail/widget/project_info_card.dart';
import 'package:portfolio_web/page/shell/page_scaffold.dart';
import 'package:portfolio_web/provider/portfolio_provider.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/widget/page_container.dart';
import 'package:portfolio_web/widget/pressable.dart';
import 'package:portfolio_web/widget/reveal.dart';
import 'package:portfolio_web/widget/tech_chip.dart';
import 'package:portfolio_web/widget/todo_note.dart';
import 'package:provider/provider.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

class ProjectDetailPage extends StatelessWidget {
  const ProjectDetailPage({super.key, required this.projectId});
  final String projectId;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PortfolioProvider>();
    if (!provider.isReady) return const SizedBox.shrink();
    final data = provider.data;
    final project = data.projectById(projectId);
    if (project == null) {
      return NotFoundPage(message: context.s.projectNotFound);
    }
    final list = data.ordered;
    final index = list.indexOf(project);
    final prev = index > 0 ? list[index - 1] : null;
    final next = index < list.length - 1 ? list[index + 1] : null;
    final mobile = Responsive.isMobile(context);

    final main = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (project.summary.isNotEmpty)
          _Block(
            title: context.s.detailSummary,
            child: Text(project.summary, style: TextSource.lead(context)),
          ),
        if (project.contributions.isNotEmpty)
          _Block(
            title: context.s.detailContributions,
            child: _Bullets(project.contributions),
          ),
        if (project.features.isNotEmpty)
          _Block(
            title: context.s.detailFeatures,
            child: _Bullets(project.features),
          ),
        if (project.tags.isNotEmpty)
          _Block(
            title: context.s.detailTech,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final t in project.tags)
                  TechChip(t, style: ChipStyle.outline),
              ],
            ),
          ),
        TodoNote(project.todo),
      ],
    );

    return PageScaffold(
      slivers: [
        SliverToBoxAdapter(
          child: PageContainer(
            padding: EdgeInsets.fromLTRB(
              Responsive.gutter(context),
              28,
              Responsive.gutter(context),
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Reveal(child: _BackLink()),
                const SizedBox(height: 28),
                Reveal(
                  delay: const Duration(milliseconds: 60),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      TechChip(project.platform, style: ChipStyle.accent),
                      TechChip(switch (project.tier) {
                        ProjectTier.featured => context.s.tierFeatured,
                        ProjectTier.other => context.s.tierOther,
                        ProjectTier.personal => context.s.tierPersonal,
                      }, style: ChipStyle.outline),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Reveal(
                  delay: const Duration(milliseconds: 120),
                  child: Text(project.name, style: TextSource.h1(context)),
                ),
                const SizedBox(height: 8),
                Reveal(
                  delay: const Duration(milliseconds: 180),
                  child: Text(
                    project.client,
                    style: TextSource.lead(
                      context,
                    ).copyWith(color: ColorSource.accent),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: PageContainer(
            padding: EdgeInsets.fromLTRB(
              Responsive.gutter(context),
              32,
              Responsive.gutter(context),
              0,
            ),
            child: Hero(
              tag: 'cover-${project.id}',
              flightShuttleBuilder: (c, a, d, f, t) =>
                  ProjectCover(project: project),
              child: ProjectGallery(project: project),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: PageContainer(
            padding: EdgeInsets.fromLTRB(
              Responsive.gutter(context),
              40,
              Responsive.gutter(context),
              0,
            ),
            child: mobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProjectInfoCard(project: project),
                      const SizedBox(height: 28),
                      main,
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 7, child: main),
                      const SizedBox(width: 40),
                      Expanded(
                        flex: 4,
                        child: ProjectInfoCard(project: project),
                      ),
                    ],
                  ),
          ),
        ),
        SliverToBoxAdapter(
          child: PageContainer(
            padding: EdgeInsets.fromLTRB(
              Responsive.gutter(context),
              56,
              Responsive.gutter(context),
              0,
            ),
            child: Reveal(
              child: LayoutBuilder(
                builder: (context, c) {
                  final cards = [
                    if (prev != null) _NavCard(project: prev, forward: false),
                    if (next != null) _NavCard(project: next, forward: true),
                  ];
                  if (c.maxWidth < 700) {
                    return Column(
                      children: [
                        for (final w in cards)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: w,
                          ),
                      ],
                    );
                  }
                  return Row(
                    children: [
                      Expanded(
                        child: prev != null ? cards.first : const SizedBox(),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: next != null ? cards.last : const SizedBox(),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _BackLink extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Pressable(
    onTap: () =>
        context.canPop() ? context.pop() : context.go(AppRoute.portfolio),
    borderRadius: 10,
    builder: (c, hover, _) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedSlide(
            duration: Motion.base,
            curve: Motion.out,
            offset: Offset(hover && !Motion.reduce(c) ? -0.3 : 0, 0),
            child: const Icon(Icons.arrow_back_rounded, size: 18),
          ),
          const SizedBox(width: 8),
          Text(
            context.s.allProjects,
            style: TextSource.small(c).copyWith(
              color: hover ? ColorSource.accent : ColorSource.textSecondary,
            ),
          ),
        ],
      ),
    ),
  );
}

class _Block extends StatelessWidget {
  const _Block({required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Reveal(
    child: Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title.toUpperCase(), style: TextSource.label()),
          const SizedBox(height: 12),
          child,
        ],
      ),
    ),
  );
}

class _Bullets extends StatelessWidget {
  const _Bullets(this.items);
  final List<String> items;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (final t in items)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 9, right: 12),
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: ColorSource.accent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Expanded(child: Text(t, style: TextSource.bodyM(context))),
            ],
          ),
        ),
    ],
  );
}

class _NavCard extends StatelessWidget {
  const _NavCard({required this.project, required this.forward});
  final Project project;
  final bool forward;

  @override
  Widget build(BuildContext context) => Pressable(
    onTap: () => context.go(AppRoute.project(project.id)),
    borderRadius: RadiusSource.lg,
    builder: (c, hover, _) => AnimatedContainer(
      duration: Motion.base,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: hover ? ColorSource.surfaceHigh : ColorSource.surface,
        borderRadius: BorderRadius.circular(RadiusSource.lg),
        border: Border.all(
          color: hover
              ? ColorSource.accent.withValues(alpha: 0.5)
              : ColorSource.border,
        ),
      ),
      child: Row(
        mainAxisAlignment: forward
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        children: [
          if (!forward) const Icon(Icons.arrow_back_rounded, size: 20),
          if (!forward) const SizedBox(width: 14),
          Flexible(
            child: Column(
              crossAxisAlignment: forward
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Text(
                  forward ? context.s.nextLabel : context.s.previousLabel,
                  style: TextSource.label(color: ColorSource.textMuted),
                ),
                const SizedBox(height: 4),
                Text(
                  project.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextSource.h4(c),
                ),
              ],
            ),
          ),
          if (forward) const SizedBox(width: 14),
          if (forward) const Icon(Icons.arrow_forward_rounded, size: 20),
        ],
      ),
    ),
  );
}
