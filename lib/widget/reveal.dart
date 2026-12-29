import 'dart:async';

import 'package:flutter/material.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/widget/scroll_scope.dart';

/// Memberi tahu builder ketika widget pertama kali masuk viewport.
/// Bila animasi dikurangi (prefers-reduced-motion) atau tidak ada ScrollScope,
/// konten langsung dianggap terlihat (progressive enhancement).
class RevealBuilder extends StatefulWidget {
  const RevealBuilder({
    super.key,
    required this.builder,
    this.delay = Duration.zero,
    this.threshold = 0.92,
  });

  final Widget Function(BuildContext context, bool shown) builder;
  final Duration delay;
  final double threshold;

  @override
  State<RevealBuilder> createState() => _RevealBuilderState();
}

class _RevealBuilderState extends State<RevealBuilder> {
  ValueNotifier<double>? _offset;
  bool _shown = false;
  bool _scheduled = false;
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = ScrollScope.maybeOf(context)?.offset;
    if (next != _offset) {
      _offset?.removeListener(_check);
      _offset = next;
      next?.addListener(_check);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_shown || _scheduled || !mounted) return;
    final ro = context.findRenderObject();
    if (ro is! RenderBox || !ro.attached || !ro.hasSize) return;
    final top = ro.localToGlobal(Offset.zero).dy;
    final h = MediaQuery.sizeOf(context).height;
    if (top < h * widget.threshold) {
      _scheduled = true;
      if (widget.delay == Duration.zero) {
        setState(() => _shown = true);
      } else {
        _timer = Timer(widget.delay, () {
          if (mounted) setState(() => _shown = true);
        });
      }
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _offset?.removeListener(_check);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final show = _shown || Motion.reduce(context) || _offset == null;
    return widget.builder(context, show);
  }
}

/// Fade + slide-up saat masuk viewport. Gunakan [delay] untuk efek stagger.
class Reveal extends StatelessWidget {
  const Reveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.dy = 28,
    this.dx = 0,
    this.duration = const Duration(milliseconds: 750),
  });

  final Widget child;
  final Duration delay;
  final double dy;
  final double dx;
  final Duration duration;

  /// Delay bertingkat: index * step (maks. 6 langkah agar daftar panjang tidak lambat).
  static Duration stagger(int index, {int stepMs = 80}) =>
      Duration(milliseconds: (index.clamp(0, 6)) * stepMs);

  @override
  Widget build(BuildContext context) {
    if (Motion.reduce(context)) return child;
    return RevealBuilder(
      delay: delay,
      builder: (context, shown) {
        return AnimatedSlide(
          duration: duration,
          curve: Motion.emphasized,
          offset: shown ? Offset.zero : Offset(dx / 100, dy / 100),
          child: AnimatedOpacity(
            duration: duration,
            curve: Curves.easeOut,
            opacity: shown ? 1 : 0,
            child: child,
          ),
        );
      },
    );
  }
}
