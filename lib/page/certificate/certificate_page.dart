import 'package:flutter/material.dart';
import 'package:portfolio_web/model/certificate.dart';
import 'package:portfolio_web/page/shell/page_scaffold.dart';
import 'package:portfolio_web/provider/portfolio_provider.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/util/launcher.dart';
import 'package:portfolio_web/widget/app_button.dart';
import 'package:portfolio_web/widget/app_image.dart';
import 'package:portfolio_web/widget/lightbox.dart';
import 'package:portfolio_web/widget/page_container.dart';
import 'package:portfolio_web/widget/pressable.dart';
import 'package:portfolio_web/widget/reveal.dart';
import 'package:portfolio_web/widget/section_heading.dart';
import 'package:portfolio_web/widget/tech_chip.dart';
import 'package:portfolio_web/widget/todo_note.dart';
import 'package:provider/provider.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

class CertificatePage extends StatelessWidget {
  const CertificatePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PortfolioProvider>();
    if (!provider.isReady) return const SizedBox.shrink();
    final certs = provider.data.certificates;
    final gutter = Responsive.gutter(context);
    return PageScaffold(
      slivers: [
        SliverToBoxAdapter(
          child: PageContainer(
            padding: EdgeInsets.fromLTRB(gutter, 48, gutter, 0),
            child: SectionHeading(
              large: true,
              label: context.s.certLabel,
              title: context.s.certCount(certs.all.length, certs.groups.length),
              subtitle: certs.intro,
              trailing: AppButton(
                label: certs.folder.label,
                icon: Icons.folder_open_rounded,
                kind: ButtonKind.secondary,
                trailingArrow: true,
                onTap: () => openUrl(certs.folder.url),
              ),
            ),
          ),
        ),
        for (final g in certs.groups)
          SliverToBoxAdapter(
            child: PageContainer(
              padding: EdgeInsets.fromLTRB(gutter, 48, gutter, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Reveal(
                    child: Row(
                      children: [
                        Text(g.name, style: TextSource.h2(context)),
                        const SizedBox(width: 14),
                        TechChip(
                          '${g.items.length}',
                          style: ChipStyle.accent,
                          small: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  LayoutBuilder(
                    builder: (context, c) {
                      final cols = c.maxWidth > 1000
                          ? 3
                          : (c.maxWidth > 620 ? 2 : 1);
                      final w = (c.maxWidth - (cols - 1) * 20) / cols;
                      return Wrap(
                        spacing: 20,
                        runSpacing: 20,
                        children: [
                          for (var i = 0; i < g.items.length; i++)
                            SizedBox(
                              width: w,
                              child: Reveal(
                                delay: Reveal.stagger(i % cols),
                                child: _CertCard(cert: g.items[i]),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        SliverToBoxAdapter(child: PageContainer(child: TodoNote(certs.todo))),
      ],
    );
  }
}

class _CertCard extends StatelessWidget {
  const _CertCard({required this.cert});
  final Certificate cert;

  @override
  Widget build(BuildContext context) {
    final hasImage = cert.image != null;
    final onTap = hasImage
        ? () => Lightbox.show(context, images: [cert.image!], title: cert.title)
        : (cert.url != null ? () => openUrl(cert.url!) : null);
    return Pressable(
      onTap: onTap,
      borderRadius: RadiusSource.lg,
      semanticLabel: hasImage ? context.s.zoomCert(cert.title) : cert.title,
      cursor: hasImage ? SystemMouseCursors.zoomIn : null,
      builder: (c, hover, _) => AnimatedContainer(
        duration: Motion.base,
        curve: Motion.out,
        transform: Matrix4.translationValues(
          0,
          hover && !Motion.reduce(c) ? -4 : 0,
          0,
        ),
        decoration: BoxDecoration(
          color: ColorSource.surface,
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
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(RadiusSource.lg - 1),
              ),
              child: AspectRatio(
                aspectRatio: 16 / 10,
                child: hasImage
                    ? AnimatedScale(
                        duration: Motion.slow,
                        curve: Motion.out,
                        scale: hover && !Motion.reduce(c) ? 1.04 : 1,
                        child: AppImage(
                          cert.image!,
                          alignment: Alignment.topLeft,
                          cacheWidth: 640,
                        ),
                      )
                    : Container(
                        color: ColorSource.surfaceHigh,
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.workspace_premium_outlined,
                              color: ColorSource.textMuted,
                              size: 30,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              context.s.certImageMissing,
                              style: TextSource.caption(),
                            ),
                          ],
                        ),
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cert.title,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextSource.h4(c).copyWith(fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      TechChip(
                        cert.issuer,
                        style: ChipStyle.outline,
                        small: true,
                      ),
                      const Spacer(),
                      if (hasImage)
                        Icon(
                          Icons.zoom_in_rounded,
                          size: 18,
                          color: hover
                              ? ColorSource.accent
                              : ColorSource.textMuted,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
