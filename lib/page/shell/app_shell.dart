import 'package:flutter/material.dart';
import 'package:portfolio_web/page/shell/nav_bar.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/widget/aurora_background.dart';
import 'package:portfolio_web/widget/scroll_scope.dart';

/// Kerangka tetap: latar bergerak, halaman aktif, dan navigasi mengambang.
class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.location, required this.child});
  final String location;
  final Widget child;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final _offset = ValueNotifier<double>(0);
  final _progress = ValueNotifier<double>(0);

  @override
  void didUpdateWidget(covariant AppShell old) {
    super.didUpdateWidget(old);
    if (old.location != widget.location) {
      _offset.value = 0;
      _progress.value = 0;
    }
  }

  @override
  void dispose() {
    _offset.dispose();
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorSource.bg,
      body: ScrollScope(
        offset: _offset,
        progress: _progress,
        child: Stack(
          children: [
            const Positioned.fill(child: AuroraBackground()),
            Positioned.fill(child: widget.child),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: NavBar(location: widget.location),
            ),
          ],
        ),
      ),
    );
  }
}
