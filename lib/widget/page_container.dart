import 'package:flutter/material.dart';
import 'package:portfolio_web/resource/dimens.dart';

/// Membatasi lebar konten dan memberi gutter responsif.
class PageContainer extends StatelessWidget {
  const PageContainer({
    super.key,
    required this.child,
    this.maxWidth = Responsive.maxContent,
    this.padding,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding:
              padding ??
              EdgeInsets.symmetric(horizontal: Responsive.gutter(context)),
          child: SizedBox(width: double.infinity, child: child),
        ),
      ),
    );
  }
}
