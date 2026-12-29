import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio_web/app/router.dart';
import 'package:portfolio_web/model/project.dart';
import 'package:portfolio_web/page/portfolio/widget/project_cover.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/widget/pressable.dart';
import 'package:portfolio_web/widget/tech_chip.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

/// Kartu proyek unggulan: cover besar, ringkasan, dan chip teknologi.
class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project, this.hero = true});
  final Project project;

  /// Aktifkan Hero ke halaman detail (nonaktif di beranda agar tidak terbang antar-halaman utama).
  final bool hero;

  @override
  Widget build(BuildContext context) {
    final reduce = Motion.reduce(context);
    return Pressable(
      onTap: () => context.go(AppRoute.project(project.id)),
      borderRadius: 22,
      semanticLabel: context.s.openDetail(project.name),
      builder: (context, active, pressed) => AnimatedContainer(
        duration: Motion.base,
        curve: Motion.out,
        transform: Matrix4.translationValues(0, active && !reduce ? -6 : 0, 0),
        decoration: BoxDecoration(
          color: ColorSource.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: active
                ? ColorSource.accent.withValues(alpha: 0.6)
                : ColorSource.border,
          ),
          boxShadow: [
            BoxShadow(
              color: active
                  ? ColorSource.accent.withValues(alpha: 0.18)
                  : Colors.black.withValues(alpha: 0.25),
              blurRadius: active ? 36 : 18,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            hero
                ? Hero(
                    tag: 'cover-${project.id}',
                    flightShuttleBuilder: (c, a, d, f, t) =>
                        ProjectCover(project: project),
                    child: ProjectCover(project: project, hover: active),
                  )
                : ProjectCover(project: project, hover: active),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        TechChip(
                          project.platform,
                          style: ChipStyle.accent,
                          small: true,
                        ),
                        const SizedBox(width: 6),
                        if (project.roleType == 'pj')
                          TechChip(
                            context.s.roleOwner,
                            style: ChipStyle.outline,
                            small: true,
                          ),
                        const Spacer(),
                        AnimatedContainer(
                          duration: Motion.base,
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: active
                                ? ColorSource.accent
                                : Colors.white.withValues(alpha: 0.06),
                          ),
                          child: AnimatedRotation(
                            duration: Motion.base,
                            turns: active && !reduce ? -0.125 : 0,
                            child: Icon(
                              Icons.arrow_forward_rounded,
                              size: 16,
                              color: active
                                  ? ColorSource.onAccent
                                  : ColorSource.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      project.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextSource.h4(context).copyWith(fontSize: 20),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      project.client,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextSource.caption(color: ColorSource.accent),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Text(
                        project.summary,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextSource.small(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Kartu ringkas untuk proyek lain dan proyek pribadi.
class ProjectTile extends StatelessWidget {
  const ProjectTile({super.key, required this.project});
  final Project project;

  @override
  Widget build(BuildContext context) {
    final reduce = Motion.reduce(context);
    return Pressable(
      onTap: () => context.go(AppRoute.project(project.id)),
      borderRadius: RadiusSource.lg,
      semanticLabel: context.s.openDetail(project.name),
      builder: (context, active, pressed) => AnimatedContainer(
        duration: Motion.base,
        curve: Motion.out,
        transform: Matrix4.translationValues(0, active && !reduce ? -3 : 0, 0),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: active ? ColorSource.surfaceHigh : ColorSource.surface,
          borderRadius: BorderRadius.circular(RadiusSource.lg),
          border: Border.all(
            color: active
                ? ColorSource.accent.withValues(alpha: 0.5)
                : ColorSource.border,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'cover-${project.id}',
              flightShuttleBuilder: (c, a, d, f, t) =>
                  ProjectCover(project: project),
              child: ProjectThumb(project: project),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextSource.h4(context).copyWith(fontSize: 16),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    project.client,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextSource.caption(),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      TechChip(
                        project.platform,
                        style: ChipStyle.accent,
                        small: true,
                      ),
                      if (project.flutter != null)
                        TechChip(
                          'Flutter ${project.flutter}',
                          style: ChipStyle.outline,
                          small: true,
                        ),
                      if (project.language != null)
                        TechChip(
                          project.language!,
                          style: ChipStyle.outline,
                          small: true,
                        ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: active ? ColorSource.accent : ColorSource.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}
