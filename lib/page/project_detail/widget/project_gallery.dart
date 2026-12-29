import 'package:flutter/material.dart';
import 'package:portfolio_web/model/project.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/widget/lightbox.dart';
import 'package:portfolio_web/widget/phone_frame.dart';
import 'package:portfolio_web/widget/pressable.dart';
import 'package:portfolio_web/widget/reveal.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

/// Galeri screenshot horizontal. Klik membuka Lightbox. Bila belum ada gambar,
/// tampil placeholder bernama proyek (jumlahnya mengikuti field `placeholders`).
class ProjectGallery extends StatelessWidget {
  const ProjectGallery({super.key, required this.project});
  final Project project;

  @override
  Widget build(BuildContext context) {
    final landscape = project.aspect > 1;
    final h = Responsive.value(
      context,
      mobile: 360.0,
      tablet: 420.0,
      desktop: 460.0,
    );
    final itemH = landscape ? h * 0.8 : h;
    final w = itemH * project.aspect;
    final count = project.hasImages
        ? project.images.length
        : (project.placeholders > 0 ? project.placeholders : 1);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: ColorSource.tierGradient(project.tier.name),
        ),
        borderRadius: BorderRadius.circular(RadiusSource.xl),
        border: Border.all(color: ColorSource.border),
      ),
      child: Center(
        child: SizedBox(
          height: itemH + 8,
          child: ListView.separated(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.value(
                context,
                mobile: 20.0,
                tablet: 32.0,
                desktop: 48.0,
              ),
            ),
            itemCount: count,
            separatorBuilder: (c, i) => const SizedBox(width: 24),
            itemBuilder: (c, i) {
              final Widget shot = project.hasImages
                  ? _Zoomable(
                      onTap: () => Lightbox.show(
                        context,
                        images: project.images,
                        initial: i,
                        title: project.name,
                      ),
                      child: PhoneShot(
                        project.images[i],
                        aspect: project.aspect,
                        cacheWidth: 700,
                      ),
                    )
                  : ShotPlaceholder(
                      name: project.name,
                      aspect: 0.5,
                      hint: i < project.placeholderHints.length
                          ? project.placeholderHints[i]
                          : null,
                    );
              return Reveal(
                delay: Reveal.stagger(i),
                dx: 24,
                dy: 0,
                child: SizedBox(
                  width: project.hasImages ? w : itemH * 0.5,
                  child: shot,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Zoomable extends StatelessWidget {
  const _Zoomable({required this.child, required this.onTap});
  final Widget child;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Pressable(
    onTap: onTap,
    borderRadius: 26,
    semanticLabel: context.s.zoomScreenshot,
    cursor: SystemMouseCursors.zoomIn,
    builder: (c, hover, _) => AnimatedScale(
      duration: Motion.base,
      curve: Motion.out,
      scale: hover && !Motion.reduce(c) ? 1.025 : 1,
      child: Stack(
        children: [
          child,
          Positioned(
            right: 12,
            bottom: 12,
            child: AnimatedOpacity(
              duration: Motion.base,
              opacity: hover ? 1 : 0,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.zoom_in_rounded, size: 18),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
