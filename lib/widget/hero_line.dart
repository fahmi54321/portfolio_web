import 'package:flutter/material.dart';
import 'package:portfolio_web/app/intro_gate.dart';
import 'package:portfolio_web/resource/motion.dart';

/// Teks yang terangkat dari balik garis (text reveal). Menunggu intro selesai.
class HeroLine extends StatefulWidget {
  const HeroLine({super.key, required this.child, this.delay = Duration.zero});
  final Widget child;
  final Duration delay;

  @override
  State<HeroLine> createState() => _HeroLineState();
}

class _HeroLineState extends State<HeroLine> {
  bool _go = false;
  bool _scheduled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (Motion.reduce(context)) {
      _go = true;
      return;
    }
    if (IntroState.isDone(context) && !_scheduled) {
      _scheduled = true;
      Future.delayed(widget.delay, () {
        if (mounted) setState(() => _go = true);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (Motion.reduce(context)) return widget.child;
    return ClipRect(
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 900),
        curve: Motion.emphasized,
        offset: _go ? Offset.zero : const Offset(0, 1.1),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 500),
          opacity: _go ? 1 : 0,
          child: widget.child,
        ),
      ),
    );
  }
}
