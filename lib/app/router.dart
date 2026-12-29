import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio_web/page/certificate/certificate_page.dart';
import 'package:portfolio_web/page/ebook/ebook_page.dart';
import 'package:portfolio_web/page/home/home_page.dart';
import 'package:portfolio_web/page/not_found_page.dart';
import 'package:portfolio_web/page/portfolio/portfolio_page.dart';
import 'package:portfolio_web/page/project_detail/project_detail_page.dart';
import 'package:portfolio_web/page/resume/resume_page.dart';
import 'package:portfolio_web/page/shell/app_shell.dart';
import 'package:portfolio_web/resource/motion.dart';

class AppRoute {
  AppRoute._();
  static const home = '/';
  static const resume = '/resume';
  static const portfolio = '/portfolio';
  static const ebook = '/ebook';
  static const certificate = '/sertifikasi';
  static String project(String id) => '/portfolio/$id';
}

CustomTransitionPage<void> _page(GoRouterState s, Widget child) =>
    CustomTransitionPage<void>(
      key: s.pageKey,
      child: child,
      transitionDuration: Motion.page,
      reverseTransitionDuration: const Duration(milliseconds: 300),
      transitionsBuilder: (context, a, sa, c) {
        if (Motion.reduce(context)) return c;
        final curved = CurvedAnimation(parent: a, curve: Motion.emphasized);
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween(
              begin: const Offset(0, 0.025),
              end: Offset.zero,
            ).animate(curved),
            child: c,
          ),
        );
      },
    );

/// Routing memakai go_router dengan strategi URL hash (/#/portfolio), sehingga
/// berjalan di hosting statis mana pun tanpa konfigurasi rewrite.
GoRouter buildRouter() => GoRouter(
  initialLocation: AppRoute.home,
  routes: [
    ShellRoute(
      builder: (context, state, child) =>
          AppShell(location: state.uri.path, child: child),
      routes: [
        GoRoute(
          path: AppRoute.home,
          pageBuilder: (c, s) => _page(s, const HomePage()),
        ),
        GoRoute(
          path: AppRoute.resume,
          pageBuilder: (c, s) => _page(s, const ResumePage()),
        ),
        GoRoute(
          path: AppRoute.portfolio,
          pageBuilder: (c, s) => _page(s, const PortfolioPage()),
          routes: [
            GoRoute(
              path: ':id',
              pageBuilder: (c, s) => _page(
                s,
                ProjectDetailPage(projectId: s.pathParameters['id']!),
              ),
            ),
          ],
        ),
        GoRoute(
          path: AppRoute.ebook,
          pageBuilder: (c, s) => _page(s, const EbookPage()),
        ),
        GoRoute(
          path: AppRoute.certificate,
          pageBuilder: (c, s) => _page(s, const CertificatePage()),
        ),
      ],
    ),
  ],
  errorPageBuilder: (c, s) => _page(s, const Scaffold(body: NotFoundPage())),
);
