import 'package:flutter/material.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/widget/reveal.dart';

/// Angka yang menghitung naik saat pertama kali terlihat.
class CountUp extends StatelessWidget {
  const CountUp({
    super.key,
    required this.value,
    required this.style,
    this.decimals = 0,
    this.suffix = '',
  });

  final double value;
  final TextStyle style;
  final int decimals;
  final String suffix;

  @override
  Widget build(BuildContext context) {
    return RevealBuilder(
      threshold: 0.98,
      builder: (context, shown) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: shown ? value : 0),
        duration: Motion.d(context, const Duration(milliseconds: 1400)),
        curve: Curves.easeOutCubic,
        builder: (c, v, _) =>
            Text('${v.toStringAsFixed(decimals)}$suffix', style: style),
      ),
    );
  }
}
