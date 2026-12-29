import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio_web/app/router.dart';
import 'package:portfolio_web/page/shell/mobile_menu.dart';
import 'package:portfolio_web/provider/portfolio_provider.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/resource/strings.dart';
import 'package:portfolio_web/widget/lang_switch.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/util/launcher.dart';
import 'package:portfolio_web/widget/app_button.dart';
import 'package:portfolio_web/widget/pressable.dart';
import 'package:portfolio_web/widget/scroll_scope.dart';
import 'package:provider/provider.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

class NavEntry {
  const NavEntry(this.label, this.path);
  final String label;
  final String path;
}

/// Urutan menu; label mengikuti bahasa aktif.
List<NavEntry> navEntriesFor(AppStrings s) => [
  NavEntry(s.navHome, AppRoute.home),
  NavEntry(s.navResume, AppRoute.resume),
  NavEntry(s.navPortfolio, AppRoute.portfolio),
  NavEntry(s.navEbook, AppRoute.ebook),
  NavEntry(s.navCert, AppRoute.certificate),
];

const _navPaths = [
  AppRoute.home,
  AppRoute.resume,
  AppRoute.portfolio,
  AppRoute.ebook,
  AppRoute.certificate,
];

int activeNavIndex(String location) {
  for (var i = _navPaths.length - 1; i > 0; i--) {
    if (location.startsWith(_navPaths[i])) return i;
  }
  return 0;
}

class NavBar extends StatelessWidget {
  const NavBar({super.key, required this.location});
  final String location;
  static const double height = 76;

  @override
  Widget build(BuildContext context) {
    final scope = ScrollScope.maybeOf(context);
    final mobile = Responsive.of(context) != DeviceSize.desktop;
    final active = activeNavIndex(location);
    final bar = ValueListenableBuilder<double>(
      valueListenable: scope?.offset ?? ValueNotifier(0),
      builder: (context, offset, child) {
        final scrolled = offset > 12;
        return AnimatedContainer(
          duration: Motion.base,
          height: height,
          decoration: BoxDecoration(
            color: scrolled
                ? ColorSource.bg.withValues(alpha: 0.78)
                : Colors.transparent,
            border: Border(
              bottom: BorderSide(
                color: scrolled ? ColorSource.border : Colors.transparent,
              ),
            ),
          ),
          child: child,
        );
      },
      child: Stack(
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: Responsive.maxContent + 96,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.gutter(context),
                ),
                child: Row(
                  children: [
                    const _Logo(),
                    const Spacer(),
                    if (mobile) ...[
                      const LangSwitch(),
                      const SizedBox(width: 4),
                      IconButton(
                        tooltip: context.s.openMenu,
                        onPressed: () => MobileMenu.show(context, active),
                        icon: const Icon(Icons.menu_rounded, size: 26),
                      ),
                    ] else ...[
                      _NavPill(active: active),
                      const Spacer(),
                      const LangSwitch(),
                      const SizedBox(width: 12),
                      _ContactCta(),
                    ],
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ValueListenableBuilder<double>(
              valueListenable: scope?.progress ?? ValueNotifier(0),
              builder: (context, p, _) => Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: p,
                  child: Container(
                    height: 2,
                    decoration: const BoxDecoration(
                      gradient: ColorSource.accentGradient,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
    // Blur hanya pada area nav (kecil) agar murah di perangkat mobile.
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: bar,
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: () => context.go(AppRoute.home),
      borderRadius: 12,
      semanticLabel: context.s.homeLabel,
      builder: (context, active, pressed) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedRotation(
              duration: Motion.base,
              turns: active && !Motion.reduce(context) ? -0.03 : 0,
              child: Container(
                width: 38,
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: ColorSource.accentGradient,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Text(
                  'FA',
                  style: TextSource.h4(
                    context,
                  ).copyWith(color: ColorSource.onAccent, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(width: 12),
            if (MediaQuery.sizeOf(context).width > 420)
              Text(
                context.read<PortfolioProvider>().isReady
                    ? context.read<PortfolioProvider>().data.profile.name
                    : 'Fahmi Abdul Aziz',
                style: TextSource.h4(context).copyWith(fontSize: 16),
              ),
          ],
        ),
      ),
    );
  }
}

/// Pil navigasi dengan indikator aktif yang meluncur ke item terpilih.
class _NavPill extends StatelessWidget {
  const _NavPill({required this.active});
  final int active;

  @override
  Widget build(BuildContext context) {
    final style = TextSource.nav();
    final navEntries = navEntriesFor(context.s);
    final widths = [
      for (final e in navEntries)
        (TextPainter(
              text: TextSpan(text: e.label, style: style),
              textDirection: TextDirection.ltr,
            )..layout()).width +
            36,
    ];
    final left = widths.take(active).fold<double>(0, (a, b) => a + b);
    final total = widths.fold<double>(0, (a, b) => a + b);
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(RadiusSource.full),
        border: Border.all(color: ColorSource.border),
      ),
      child: SizedBox(
        width: total,
        height: 40,
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: Motion.d(context, const Duration(milliseconds: 420)),
              curve: Motion.emphasized,
              left: left,
              top: 0,
              bottom: 0,
              width: widths[active],
              child: Container(
                decoration: BoxDecoration(
                  gradient: ColorSource.accentGradient,
                  borderRadius: BorderRadius.circular(RadiusSource.full),
                  boxShadow: [
                    BoxShadow(
                      color: ColorSource.accent.withValues(alpha: 0.35),
                      blurRadius: 16,
                    ),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                for (var i = 0; i < navEntries.length; i++)
                  SizedBox(
                    width: widths[i],
                    child: Pressable(
                      onTap: () => context.go(navEntries[i].path),
                      borderRadius: RadiusSource.full,
                      builder: (context, hover, pressed) => Center(
                        child: AnimatedDefaultTextStyle(
                          duration: Motion.base,
                          style: style.copyWith(
                            color: i == active
                                ? ColorSource.onAccent
                                : (hover
                                      ? ColorSource.textPrimary
                                      : ColorSource.textSecondary),
                            fontWeight: i == active
                                ? FontWeight.w600
                                : FontWeight.w500,
                          ),
                          child: Text(navEntries[i].label),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactCta extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final p = context.watch<PortfolioProvider>();
    final mail = p.isReady ? p.data.profile.contact('Email')?.url : null;
    return AppButton(
      label: context.s.contactMe,
      icon: Icons.mail_outline_rounded,
      kind: ButtonKind.secondary,
      compact: true,
      onTap: mail == null ? null : () => openUrl(mail),
    );
  }
}
