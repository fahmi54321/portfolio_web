import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:portfolio_web/app/intro_gate.dart';
import 'package:portfolio_web/app/router.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  final _router = buildRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: context.s.siteTitle,
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
      scrollBehavior: const _WebScrollBehavior(),
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        fontFamily: 'Inter',
        scaffoldBackgroundColor: ColorSource.bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: ColorSource.accent,
          brightness: Brightness.dark,
          surface: ColorSource.surface,
        ),
        splashFactory: InkRipple.splashFactory,
        tooltipTheme: TooltipThemeData(
          decoration: BoxDecoration(
            color: ColorSource.surfaceHigh,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: ColorSource.border),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 12,
            color: ColorSource.textPrimary,
          ),
          waitDuration: const Duration(milliseconds: 350),
        ),
        scrollbarTheme: ScrollbarThemeData(
          thumbColor: WidgetStatePropertyAll(
            Colors.white.withValues(alpha: 0.18),
          ),
          radius: const Radius.circular(8),
          thickness: const WidgetStatePropertyAll(6),
        ),
      ),
      builder: (context, child) =>
          IntroGate(child: child ?? const SizedBox.shrink()),
    );
  }
}

/// Mengizinkan seret dengan mouse (mis. galeri horizontal) selain sentuh.
class _WebScrollBehavior extends MaterialScrollBehavior {
  const _WebScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
    PointerDeviceKind.stylus,
  };
}
