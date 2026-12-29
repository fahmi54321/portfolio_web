import 'package:flutter/material.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/widget/app_image.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

/// Bingkai perangkat sederhana. Rasio mengikuti screenshot (potret = ponsel, lanskap = tablet/web).
class PhoneFrame extends StatelessWidget {
  const PhoneFrame({
    super.key,
    required this.child,
    this.aspect = 0.5,
    this.shadow = true,
  });

  final Widget child;
  final double aspect;
  final bool shadow;

  @override
  Widget build(BuildContext context) {
    final landscape = aspect > 1;
    final outer = landscape ? 14.0 : 26.0;
    final bezel = landscape ? 5.0 : 6.0;
    return AspectRatio(
      aspectRatio: aspect,
      child: Container(
        padding: EdgeInsets.all(bezel),
        decoration: BoxDecoration(
          color: const Color(0xFF05080F),
          borderRadius: BorderRadius.circular(outer),
          border: Border.all(color: const Color(0xFF2B3552), width: 1.5),
          boxShadow: shadow
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.45),
                    blurRadius: 30,
                    offset: const Offset(0, 16),
                  ),
                ]
              : null,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(outer - bezel),
          child: Stack(
            fit: StackFit.expand,
            children: [
              child,
              if (!landscape)
                Positioned(
                  top: 6,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      width: 34,
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Screenshot proyek di dalam bingkai.
class PhoneShot extends StatelessWidget {
  const PhoneShot(
    this.path, {
    super.key,
    this.aspect = 0.5,
    this.cacheWidth = 520,
  });
  final String path;
  final double aspect;
  final int cacheWidth;

  @override
  Widget build(BuildContext context) => PhoneFrame(
    aspect: aspect,
    child: AppImage(path, cacheWidth: cacheWidth),
  );
}

/// Placeholder konsisten untuk screenshot yang belum tersedia (bukan gambar palsu).
class ShotPlaceholder extends StatelessWidget {
  const ShotPlaceholder({
    super.key,
    required this.name,
    this.hint,
    this.aspect = 0.5,
    this.compact = false,
  });

  final String name;
  final String? hint;
  final double aspect;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return PhoneFrame(
      aspect: aspect,
      shadow: false,
      child: CustomPaint(
        painter: _DashPainter(),
        child: Container(
          color: ColorSource.surface,
          padding: const EdgeInsets.all(12),
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.add_photo_alternate_outlined,
                color: ColorSource.textMuted,
                size: compact ? 22 : 30,
              ),
              if (!compact) ...[
                const SizedBox(height: 8),
                Text(
                  context.s.screenshotMissing,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11.5,
                    color: ColorSource.textMuted,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  name,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 11,
                    color: ColorSource.accent,
                    height: 1.3,
                  ),
                ),
                if (hint != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    hint!,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 10.5,
                      color: ColorSource.textMuted,
                      height: 1.3,
                    ),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _DashPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = Colors.white.withValues(alpha: 0.16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final r = RRect.fromRectAndRadius(
      Rect.fromLTWH(8, 8, size.width - 16, size.height - 16),
      const Radius.circular(14),
    );
    final path = Path()..addRRect(r);
    for (final m in path.computeMetrics()) {
      double d = 0;
      while (d < m.length) {
        canvas.drawPath(m.extractPath(d, d + 6), p);
        d += 11;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
