import 'package:flutter/material.dart';
import 'package:portfolio_web/model/project.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/widget/app_image.dart';
import 'package:portfolio_web/widget/phone_frame.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

/// Cover kartu proyek: screenshot dalam bingkai di atas latar gradien.
/// [hover] memicu zoom/geser halus. Proyek tanpa gambar memakai placeholder bernama.
class ProjectCover extends StatelessWidget {
  const ProjectCover({
    super.key,
    required this.project,
    this.hover = false,
    this.aspectRatio = 4 / 3,
  });
  final Project project;
  final bool hover;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    final colors = ColorSource.tierGradient(project.tier.name);
    final reduce = Motion.reduce(context);
    final zoom = hover && !reduce;
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(21)),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: colors,
            ),
          ),
          child: LayoutBuilder(
            builder: (context, c) => Stack(
              children: [
                Positioned(
                  right: -c.maxWidth * 0.2,
                  top: -c.maxWidth * 0.25,
                  child: Container(
                    width: c.maxWidth * 0.8,
                    height: c.maxWidth * 0.8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          ColorSource.accent.withValues(alpha: 0.22),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                if (project.hasImages)
                  ..._shots(c, zoom)
                else
                  _placeholder(context, c),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _shots(BoxConstraints c, bool zoom) {
    final h = c.maxHeight;
    final imgs = project.images;
    if (project.aspect > 1) {
      // Lanskap: satu tampilan lebar di tengah.
      final w = c.maxWidth * 0.78;
      return [
        Align(
          alignment: Alignment.center,
          child: AnimatedScale(
            duration: Motion.slow,
            curve: Motion.out,
            scale: zoom ? 1.06 : 1,
            child: SizedBox(
              width: w,
              child: PhoneShot(
                imgs.first,
                aspect: project.aspect,
                cacheWidth: 640,
              ),
            ),
          ),
        ),
      ];
    }
    final pw = h * 0.78 * project.aspect;
    Widget phone(
      String path,
      double dx,
      double dy,
      double rot,
      double scaleHover,
    ) => Positioned(
      left: c.maxWidth / 2 - pw / 2 + dx,
      top: dy,
      width: pw,
      child: AnimatedSlide(
        duration: Motion.slow,
        curve: Motion.out,
        offset: Offset(0, zoom ? -0.04 : 0),
        child: AnimatedScale(
          duration: Motion.slow,
          curve: Motion.out,
          scale: zoom ? scaleHover : 1,
          child: Transform.rotate(
            angle: rot,
            child: PhoneShot(path, aspect: project.aspect, cacheWidth: 420),
          ),
        ),
      ),
    );
    if (imgs.length == 1) {
      return [phone(imgs.first, 0, h * 0.14, 0, 1.05)];
    }
    return [
      phone(imgs[1], pw * 0.42, h * 0.07, 0.07, 1.05),
      phone(imgs[0], -pw * 0.42, h * 0.2, -0.05, 1.07),
    ];
  }

  Widget _placeholder(BuildContext context, BoxConstraints c) {
    final initials = project.name
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty && RegExp(r'[A-Za-z]').hasMatch(w[0]))
        .take(2)
        .map((w) => w[0].toUpperCase())
        .join();
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 84,
            height: 84,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: ColorSource.border),
            ),
            child: Text(
              initials,
              style: TextSource.h2(context).copyWith(color: ColorSource.accent),
            ),
          ),
          const SizedBox(height: 12),
          Text(context.s.screenshotMissing, style: TextSource.caption()),
        ],
      ),
    );
  }
}

/// Thumbnail kecil untuk kartu ringkas.
class ProjectThumb extends StatelessWidget {
  const ProjectThumb({super.key, required this.project, this.size = 64});
  final Project project;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = ColorSource.tierGradient(project.tier.name);
    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(colors: colors),
        border: Border.all(color: ColorSource.border),
      ),
      child: project.hasImages
          ? AppImage(
              project.images.first,
              cacheWidth: 200,
              alignment: Alignment.topCenter,
              fit: project.aspect > 1 ? BoxFit.cover : BoxFit.fitWidth,
            )
          : Icon(
              Icons.add_photo_alternate_outlined,
              color: ColorSource.textMuted,
              size: size * 0.4,
            ),
    );
  }
}
