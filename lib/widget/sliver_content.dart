import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:portfolio_web/resource/dimens.dart';

/// Padding horizontal sliver yang sejajar dengan [PageContainer] (lebar maksimum + gutter).
class SliverContent extends StatelessWidget {
  const SliverContent({
    super.key,
    required this.sliver,
    this.top = 0,
    this.bottom = 0,
  });
  final Widget sliver;
  final double top;
  final double bottom;

  @override
  Widget build(BuildContext context) {
    final gutter = Responsive.gutter(context);
    return SliverLayoutBuilder(
      builder: (context, c) {
        final side = math.max(
          gutter,
          (c.crossAxisExtent - Responsive.maxContent) / 2 + gutter,
        );
        return SliverPadding(
          padding: EdgeInsets.fromLTRB(side, top, side, bottom),
          sliver: sliver,
        );
      },
    );
  }
}
