import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

/// Penampil gambar layar penuh: geser, zoom (cubit/scroll), panah keyboard, Esc untuk menutup.
class Lightbox extends StatefulWidget {
  const Lightbox({
    super.key,
    required this.images,
    this.initial = 0,
    this.title,
  });

  final List<String> images;
  final int initial;
  final String? title;

  static Future<void> show(
    BuildContext context, {
    required List<String> images,
    int initial = 0,
    String? title,
  }) {
    return showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: context.sRead.close,
      barrierColor: Colors.black.withValues(alpha: 0.88),
      transitionDuration: Motion.d(context, const Duration(milliseconds: 260)),
      pageBuilder: (c, a, s) =>
          Lightbox(images: images, initial: initial, title: title),
      transitionBuilder: (c, a, s, child) => FadeTransition(
        opacity: CurvedAnimation(parent: a, curve: Curves.easeOut),
        child: ScaleTransition(
          scale: Tween(
            begin: 0.97,
            end: 1.0,
          ).animate(CurvedAnimation(parent: a, curve: Motion.out)),
          child: child,
        ),
      ),
    );
  }

  @override
  State<Lightbox> createState() => _LightboxState();
}

class _LightboxState extends State<Lightbox> {
  late final PageController _pc = PageController(initialPage: widget.initial);
  late int _i = widget.initial;

  void _go(int d) {
    final n = (_i + d).clamp(0, widget.images.length - 1);
    if (n == _i) return;
    _pc.animateToPage(
      n,
      duration: Motion.d(context, Motion.base),
      curve: Motion.out,
    );
  }

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final multi = widget.images.length > 1;
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            Navigator.of(context).maybePop(),
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _go(-1),
        const SingleActivator(LogicalKeyboardKey.arrowRight): () => _go(1),
      },
      child: Focus(
        autofocus: true,
        child: Material(
          color: Colors.transparent,
          child: Stack(
            children: [
              Positioned.fill(
                child: PageView.builder(
                  controller: _pc,
                  itemCount: widget.images.length,
                  onPageChanged: (v) => setState(() => _i = v),
                  itemBuilder: (c, i) => GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => Navigator.of(context).maybePop(),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 72, 16, 48),
                      child: InteractiveViewer(
                        minScale: 1,
                        maxScale: 4,
                        child: Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              widget.images[i],
                              fit: BoxFit.contain,
                              filterQuality: FilterQuality.high,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 16,
                left: 20,
                right: 20,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.title ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextSource.h4(context),
                      ),
                    ),
                    if (multi)
                      Text(
                        '${_i + 1} / ${widget.images.length}',
                        style: TextSource.caption(),
                      ),
                    const SizedBox(width: 12),
                    IconButton.filledTonal(
                      tooltip: context.s.closeEsc,
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              if (multi && _i > 0)
                Positioned(
                  left: 12,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: _Arrow(
                      Icons.chevron_left_rounded,
                      context.s.lightboxPrev,
                      () => _go(-1),
                    ),
                  ),
                ),
              if (multi && _i < widget.images.length - 1)
                Positioned(
                  right: 12,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: _Arrow(
                      Icons.chevron_right_rounded,
                      context.s.lightboxNext,
                      () => _go(1),
                    ),
                  ),
                ),
              Positioned(
                bottom: 14,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    context.s.lightboxHint,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 11.5,
                      color: ColorSource.textMuted,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Arrow extends StatelessWidget {
  const _Arrow(this.icon, this.tooltip, this.onTap);
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => IconButton.filledTonal(
    tooltip: tooltip,
    onPressed: onTap,
    iconSize: 30,
    icon: Icon(icon),
  );
}
