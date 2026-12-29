import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/motion.dart';

/// Latar bergerak pelan: tiga cahaya radial + grid tipis. Murah di GPU (tanpa blur).
/// Mati otomatis bila pengguna meminta pengurangan gerak.
class AuroraBackground extends StatefulWidget {
  const AuroraBackground({super.key});

  @override
  State<AuroraBackground> createState() => _AuroraBackgroundState();
}

class _AuroraBackgroundState extends State<AuroraBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 28),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (Motion.reduce(context)) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => CustomPaint(
          painter: _AuroraPainter(_c.value),
          size: Size.infinite,
          isComplex: true,
        ),
      ),
    );
  }
}

class _AuroraPainter extends CustomPainter {
  _AuroraPainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = ColorSource.bg);
    final a = t * 2 * math.pi;
    final r = size.shortestSide.clamp(420.0, 900.0);

    void blob(Offset c, double radius, Color color, double alpha) {
      final rect = Rect.fromCircle(center: c, radius: radius);
      canvas.drawCircle(
        c,
        radius,
        Paint()
          ..shader = RadialGradient(
            colors: [
              color.withValues(alpha: alpha),
              color.withValues(alpha: 0),
            ],
          ).createShader(rect),
      );
    }

    blob(
      Offset(
        size.width * (0.82 + 0.06 * math.sin(a)),
        size.height * (0.12 + 0.05 * math.cos(a)),
      ),
      r * 0.9,
      ColorSource.accent,
      0.16,
    );
    blob(
      Offset(
        size.width * (0.10 + 0.05 * math.cos(a + 1)),
        size.height * (0.55 + 0.06 * math.sin(a + 1)),
      ),
      r * 0.85,
      ColorSource.sky,
      0.10,
    );
    blob(
      Offset(
        size.width * (0.55 + 0.08 * math.sin(a + 2)),
        size.height * (0.98 + 0.03 * math.cos(a + 2)),
      ),
      r * 0.8,
      const Color(0xFF8B5CF6),
      0.10,
    );

    final grid = Paint()
      ..color = Colors.white.withValues(alpha: 0.025)
      ..strokeWidth = 1;
    const step = 72.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
  }

  @override
  bool shouldRepaint(covariant _AuroraPainter old) => old.t != t;
}
