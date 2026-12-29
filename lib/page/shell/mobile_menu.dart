import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio_web/page/shell/nav_bar.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

/// Menu layar penuh untuk mobile/tablet dengan item yang muncul bergantian.
class MobileMenu extends StatelessWidget {
  const MobileMenu({super.key, required this.active});
  final int active;

  static Future<void> show(BuildContext context, int active) {
    return showGeneralDialog(
      context: context,
      barrierLabel: context.sRead.closeMenu,
      barrierDismissible: true,
      barrierColor: Colors.transparent,
      transitionDuration: Motion.d(context, const Duration(milliseconds: 350)),
      pageBuilder: (c, a, s) => MobileMenu(active: active),
      transitionBuilder: (c, a, s, child) => FadeTransition(
        opacity: CurvedAnimation(parent: a, curve: Curves.easeOut),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final reduce = Motion.reduce(context);
    final navEntries = navEntriesFor(context.s);
    return Material(
      color: ColorSource.bg.withValues(alpha: 0.97),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 12, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  tooltip: context.s.closeMenu,
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded, size: 28),
                ),
              ),
              const Spacer(),
              for (var i = 0; i < navEntries.length; i++)
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: reduce ? 1 : 0, end: 1),
                  duration: Duration(milliseconds: reduce ? 0 : 450 + i * 90),
                  curve: Motion.emphasized,
                  builder: (c, v, child) => Opacity(
                    opacity: v,
                    child: Transform.translate(
                      offset: Offset(0, (1 - v) * 24),
                      child: child,
                    ),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      Navigator.of(context).pop();
                      context.go(navEntries[i].path);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 4,
                      ),
                      child: Row(
                        children: [
                          Text(
                            '0${i + 1}',
                            style: TextSource.label(
                              color: i == active
                                  ? ColorSource.accent
                                  : ColorSource.textMuted,
                            ),
                          ),
                          const SizedBox(width: 18),
                          Text(
                            navEntries[i].label,
                            style: TextSource.h1(context).copyWith(
                              color: i == active
                                  ? ColorSource.accent
                                  : ColorSource.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
