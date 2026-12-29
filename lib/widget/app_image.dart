import 'package:flutter/material.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/motion.dart';

/// Image.asset dengan fade-in saat selesai didecode dan fallback bila aset hilang.
class AppImage extends StatelessWidget {
  const AppImage(
    this.path, {
    super.key,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.cacheWidth,
  });

  final String path;
  final BoxFit fit;
  final Alignment alignment;

  /// Lebar decode (px). Isi agar gambar besar tidak didecode penuh.
  final int? cacheWidth;

  @override
  Widget build(BuildContext context) {
    final reduce = Motion.reduce(context);
    return Image.asset(
      path,
      fit: fit,
      alignment: alignment,
      cacheWidth: cacheWidth,
      filterQuality: FilterQuality.medium,
      gaplessPlayback: true,
      frameBuilder: (context, child, frame, sync) {
        if (sync || reduce) return child;
        return AnimatedOpacity(
          opacity: frame == null ? 0 : 1,
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeOut,
          child: child,
        );
      },
      errorBuilder: (context, e, s) => Container(
        color: ColorSource.surfaceHigh,
        alignment: Alignment.center,
        child: const Icon(
          Icons.broken_image_outlined,
          color: ColorSource.textMuted,
        ),
      ),
    );
  }
}
