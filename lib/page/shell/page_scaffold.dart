import 'package:flutter/material.dart';
import 'package:portfolio_web/page/shell/footer.dart';
import 'package:portfolio_web/page/shell/nav_bar.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/widget/scroll_scope.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

/// Dasar semua halaman: CustomScrollView + footer + tombol kembali ke atas.
/// Posisi scroll dipublikasikan ke [ScrollScope] hanya saat halaman ini aktif.
class PageScaffold extends StatefulWidget {
  const PageScaffold({super.key, required this.slivers});
  final List<Widget> slivers;

  @override
  State<PageScaffold> createState() => _PageScaffoldState();
}

class _PageScaffoldState extends State<PageScaffold> {
  final ScrollController _sc = ScrollController();
  final ValueNotifier<bool> _showTop = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    _sc.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_sc.hasClients) return;
    final route = ModalRoute.of(context);
    final scope = ScrollScope.maybeOf(context);
    final max = _sc.position.maxScrollExtent;
    if (route?.isCurrent ?? true) {
      scope?.offset.value = _sc.offset;
      scope?.progress.value = max <= 0 ? 0 : (_sc.offset / max).clamp(0.0, 1.0);
    }
    _showTop.value = _sc.offset > 700;
  }

  @override
  void dispose() {
    _sc.dispose();
    _showTop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomScrollView(
          controller: _sc,
          slivers: [
            const SliverToBoxAdapter(child: SizedBox(height: NavBar.height)),
            ...widget.slivers,
            const SliverToBoxAdapter(child: SiteFooter()),
          ],
        ),
        Positioned(
          right: 20,
          bottom: 20,
          child: ValueListenableBuilder<bool>(
            valueListenable: _showTop,
            builder: (context, show, _) => AnimatedSlide(
              duration: Motion.base,
              curve: Motion.out,
              offset: show ? Offset.zero : const Offset(0, 1.6),
              child: AnimatedOpacity(
                duration: Motion.base,
                opacity: show ? 1 : 0,
                child: IgnorePointer(
                  ignoring: !show,
                  child: Tooltip(
                    message: context.s.backToTop,
                    child: Material(
                      color: ColorSource.surfaceHigh,
                      shape: const CircleBorder(
                        side: BorderSide(color: ColorSource.borderStrong),
                      ),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => _sc.animateTo(
                          0,
                          duration: Motion.d(
                            context,
                            const Duration(milliseconds: 700),
                          ),
                          curve: Curves.easeInOutCubic,
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(12),
                          child: Icon(Icons.arrow_upward_rounded, size: 20),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
