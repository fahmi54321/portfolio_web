import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:portfolio_web/model/project.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/widget/phone_frame.dart';

/// Showcase ponsel di hero: screenshot berganti otomatis (crossfade), mengambang pelan,
/// Semua gerak dimatikan bila reduce-motion aktif.
class HeroShowcase extends StatefulWidget {
  const HeroShowcase({super.key, required this.projects, required this.badges});
  final List<Project> projects;
  final List<String> badges;

  @override
  State<HeroShowcase> createState() => _HeroShowcaseState();
}

class _HeroShowcaseState extends State<HeroShowcase>
    with SingleTickerProviderStateMixin {
  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );
  Timer? _timer;
  int _i = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _timer?.cancel();
    if (Motion.reduce(context)) {
      _float.stop();
    } else {
      if (!_float.isAnimating) _float.repeat(reverse: true);
      _timer = Timer.periodic(const Duration(milliseconds: 3800), (_) {
        if (mounted && widget.projects.isNotEmpty) {
          setState(() => _i = (_i + 1) % widget.projects.length);
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _float.dispose();
    super.dispose();
  }

  Project _at(int k) => widget.projects[(_i + k) % widget.projects.length];

  @override
  Widget build(BuildContext context) {
    if (widget.projects.isEmpty) return const SizedBox.shrink();
    final reduce = Motion.reduce(context);
    return LayoutBuilder(
      builder: (context, c) {
        final phoneW = math.min(c.maxWidth * 0.52, 270.0);
        final phoneH = phoneW * 2.0;
        return SizedBox(
          height: phoneH + 70,
          child: AnimatedBuilder(
            animation: _float,
            builder: (context, child) {
              final dy = reduce
                  ? 0.0
                  : (Curves.easeInOut.transform(_float.value) - 0.5) * 16;
              return Transform.translate(offset: Offset(0, dy), child: child);
            },
            child: Stack(
              alignment: Alignment.topCenter,
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: 34,
                  left: c.maxWidth / 2 - phoneW * 1.02,
                  width: phoneW * 0.8,
                  child: Opacity(
                    opacity: 0.5,
                    child: Transform.rotate(
                      angle: -0.12,
                      child: _shot(
                        _at(widget.projects.length - 1),
                        phoneW * 0.8,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 34,
                  right: c.maxWidth / 2 - phoneW * 1.02,
                  width: phoneW * 0.8,
                  child: Opacity(
                    opacity: 0.5,
                    child: Transform.rotate(
                      angle: 0.12,
                      child: _shot(_at(1), phoneW * 0.8),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  width: phoneW,
                  child: AnimatedSwitcher(
                    duration: reduce
                        ? Duration.zero
                        : const Duration(milliseconds: 700),
                    switchInCurve: Curves.easeOutCubic,
                    transitionBuilder: (child, a) => FadeTransition(
                      opacity: a,
                      child: ScaleTransition(
                        scale: Tween(begin: 0.96, end: 1.0).animate(a),
                        child: child,
                      ),
                    ),
                    child: KeyedSubtree(
                      key: ValueKey(_at(0).id),
                      child: _shot(_at(0), phoneW),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  child: AnimatedSwitcher(
                    duration: reduce
                        ? Duration.zero
                        : const Duration(milliseconds: 500),
                    child: Container(
                      key: ValueKey(_at(0).id),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: ColorSource.surfaceHigh.withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(color: ColorSource.borderStrong),
                      ),
                      child: Text(
                        '${_at(0).name}  ·  ${_at(0).client}',
                        style: TextSource.caption(
                          color: ColorSource.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
                for (var k = 0; k < widget.badges.length && k < 3; k++)
                  _badge(c, k, phoneW, reduce),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _shot(Project p, double w) => SizedBox(
    width: w,
    child: PhoneShot(p.images.first, aspect: p.aspect, cacheWidth: 560),
  );

  Widget _badge(BoxConstraints c, int k, double phoneW, bool reduce) {
    final left = k.isEven;
    final top = [60.0, 190.0, 330.0][k];
    return Positioned(
      top: top,
      left: left ? math.max(0, c.maxWidth / 2 - phoneW * 0.95) : null,
      right: left ? null : math.max(0, c.maxWidth / 2 - phoneW * 0.95),
      child: AnimatedBuilder(
        animation: _float,
        builder: (context, child) {
          final v = reduce
              ? 0.0
              : math.sin((_float.value + k * 0.33) * math.pi) * 8;
          return Transform.translate(offset: Offset(0, v), child: child);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: ColorSource.surfaceHigh.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: ColorSource.borderStrong),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: [
                    ColorSource.accent,
                    ColorSource.sky,
                    ColorSource.mint,
                  ][k],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                widget.badges[k],
                style: TextSource.body(
                  13,
                  color: ColorSource.textPrimary,
                  wght: 600,
                  h: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
