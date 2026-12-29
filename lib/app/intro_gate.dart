import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:portfolio_web/provider/portfolio_provider.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:provider/provider.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

/// Memberi tahu widget lain (mis. hero) kapan animasi pembuka selesai.
class IntroState extends InheritedNotifier<ValueNotifier<bool>> {
  const IntroState({
    super.key,
    required ValueNotifier<bool> done,
    required super.child,
  }) : super(notifier: done);

  static bool isDone(BuildContext c) =>
      c.dependOnInheritedWidgetOfExactType<IntroState>()?.notifier?.value ??
      true;
}

/// Layar pembuka: monogram digambar, lalu memudar saat data siap.
/// Dengan reduce-motion, layar langsung hilang begitu data siap.
class IntroGate extends StatefulWidget {
  const IntroGate({super.key, required this.child});
  final Widget child;

  @override
  State<IntroGate> createState() => _IntroGateState();
}

class _IntroGateState extends State<IntroGate> with TickerProviderStateMixin {
  late final AnimationController _draw = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  )..forward();
  late final AnimationController _out = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
  );
  final ValueNotifier<bool> _done = ValueNotifier(false);
  bool _started = false;
  // Disimpan agar dispose() tidak mencari provider lewat context yang sudah nonaktif.
  late PortfolioProvider _provider;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _provider = context.read<PortfolioProvider>();
    if (!_provider.isReady) _provider.addListener(_onData);
    _maybeFinish();
  }

  void _onData() => _maybeFinish();

  Future<void> _maybeFinish() async {
    if (_started || !mounted) return;
    final p = context.read<PortfolioProvider>();
    if (!p.isReady) return;
    _started = true;
    p.removeListener(_onData);
    try {
      await precacheImage(AssetImage(p.data.profile.photo), context);
    } catch (_) {}
    if (!mounted) return;
    if (Motion.reduce(context)) {
      _draw.value = 1;
    } else {
      await _draw.forward().orCancel.catchError((_) {});
    }
    if (!mounted) return;
    _done.value = true;
    if (Motion.reduce(context)) {
      _out.value = 1;
    } else {
      await _out.forward().orCancel.catchError((_) {});
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _provider.removeListener(_onData);
    _draw.dispose();
    _out.dispose();
    _done.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final error = context.watch<PortfolioProvider>().status == LoadStatus.error;
    final finished = _out.isCompleted;
    return IntroState(
      done: _done,
      child: Stack(
        children: [
          Positioned.fill(child: widget.child),
          if (!finished)
            Positioned.fill(
              child: IgnorePointer(
                ignoring: _done.value,
                child: FadeTransition(
                  opacity: ReverseAnimation(_out),
                  child: Scaffold(
                    backgroundColor: ColorSource.bg,
                    body: Center(
                      child: error
                          ? Text(
                              context.s.loadFailed,
                              style: TextSource.bodyM(context),
                            )
                          : AnimatedBuilder(
                              animation: _draw,
                              builder: (context, _) => Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(
                                    width: 96,
                                    height: 96,
                                    child: CustomPaint(
                                      painter: _RingPainter(
                                        Curves.easeInOut.transform(_draw.value),
                                      ),
                                      child: Center(
                                        child: Opacity(
                                          opacity: Curves.easeIn.transform(
                                            ((_draw.value - 0.2) / 0.5).clamp(
                                              0.0,
                                              1.0,
                                            ),
                                          ),
                                          child: Text(
                                            'FA',
                                            style: TextSource.h2(context)
                                                .copyWith(
                                                  color: ColorSource.accent,
                                                  fontSize: 32,
                                                ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 22),
                                  Opacity(
                                    opacity: ((_draw.value - 0.4) / 0.4).clamp(
                                      0.0,
                                      1.0,
                                    ),
                                    child: Text(
                                      'Fahmi Abdul Aziz',
                                      style: TextSource.h4(context),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Opacity(
                                    opacity: ((_draw.value - 0.55) / 0.4).clamp(
                                      0.0,
                                      1.0,
                                    ),
                                    child: Text(
                                      'MOBILE DEVELOPER',
                                      style: TextSource.label(
                                        color: ColorSource.textMuted,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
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

class _RingPainter extends CustomPainter {
  _RingPainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawArc(
      rect.deflate(3),
      0,
      2 * math.pi,
      false,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.08)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
    canvas.drawArc(
      rect.deflate(3),
      -math.pi / 2,
      2 * math.pi * t,
      false,
      Paint()
        ..shader = const SweepGradient(
          colors: [ColorSource.accent, ColorSource.accentDeep],
          startAngle: -math.pi / 2,
          endAngle: 3 * math.pi / 2,
        ).createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) => old.t != t;
}
