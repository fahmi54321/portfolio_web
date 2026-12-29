import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio_web/app/router.dart';
import 'package:portfolio_web/data/portfolio_data.dart';
import 'package:portfolio_web/model/project.dart';
import 'package:portfolio_web/page/home/widget/hero_showcase.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/util/icon_map.dart';
import 'package:portfolio_web/util/launcher.dart';
import 'package:portfolio_web/widget/app_button.dart';
import 'package:portfolio_web/widget/count_up.dart';
import 'package:portfolio_web/widget/hero_line.dart';
import 'package:portfolio_web/widget/page_container.dart';
import 'package:portfolio_web/widget/reveal.dart';
import 'package:portfolio_web/widget/typing_text.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.data});
  final PortfolioData data;

  @override
  Widget build(BuildContext context) {
    final profile = data.profile;
    final desktop = Responsive.isDesktop(context);
    final showcaseProjects = data.projects
        .where(
          (p) =>
              p.hasImages && p.aspect < 0.65 && p.tier != ProjectTier.personal,
        )
        .take(6)
        .toList();
    final names = profile.name.split(' ');
    final first = names.first;
    final rest = names.skip(1).join(' ');

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HeroLine(
          delay: const Duration(milliseconds: 0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 32,
                height: 2,
                decoration: const BoxDecoration(
                  gradient: ColorSource.accentGradient,
                ),
              ),
              const SizedBox(width: 12),
              Text(context.s.heroHello, style: TextSource.label()),
            ],
          ),
        ),
        const SizedBox(height: 18),
        HeroLine(
          delay: const Duration(milliseconds: 100),
          child: Text(first, style: TextSource.display(context)),
        ),
        HeroLine(
          delay: const Duration(milliseconds: 220),
          child: ShaderMask(
            shaderCallback: (r) => ColorSource.accentGradient.createShader(r),
            blendMode: BlendMode.srcIn,
            child: Text(
              rest,
              style: TextSource.display(context).copyWith(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 20),
        HeroLine(
          delay: const Duration(milliseconds: 360),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.s.heroIm,
                style: TextSource.h3(context).copyWith(
                  color: ColorSource.textSecondary,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Flexible(
                child: TypingText(
                  words: profile.roles,
                  style: TextSource.h3(
                    context,
                  ).copyWith(color: ColorSource.textPrimary),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Reveal(
          delay: const Duration(milliseconds: 1000),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(profile.tagline, style: TextSource.lead(context)),
          ),
        ),
        const SizedBox(height: 32),
        Reveal(
          delay: const Duration(milliseconds: 1150),
          child: Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              AppButton(
                label: context.s.viewProjects,
                trailingArrow: true,
                onTap: () => context.go(AppRoute.portfolio),
              ),
              AppButton(
                label: context.s.contactMe,
                icon: Icons.mail_outline_rounded,
                kind: ButtonKind.secondary,
                onTap: () => openUrl(profile.contact('Email')?.url ?? ''),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        Reveal(
          delay: const Duration(milliseconds: 1300),
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final c in profile.contacts.where((c) => c.label != 'Email'))
                SocialIconButton(
                  icon: iconFromName(c.icon),
                  tooltip: '${c.label}: ${c.value}',
                  onTap: () => openUrl(c.url),
                ),
            ],
          ),
        ),
      ],
    );

    final showcase = Reveal(
      delay: const Duration(milliseconds: 700),
      dy: 40,
      child: HeroShowcase(
        projects: showcaseProjects,
        badges: const ['Flutter', 'Kotlin / Java', 'Clean Architecture'],
      ),
    );

    return PageContainer(
      padding: EdgeInsets.fromLTRB(
        Responsive.gutter(context),
        desktop ? 40 : 24,
        Responsive.gutter(context),
        0,
      ),
      child: Column(
        children: [
          desktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 6, child: text),
                    const SizedBox(width: 32),
                    Expanded(flex: 5, child: showcase),
                  ],
                )
              : Column(children: [text, const SizedBox(height: 56), showcase]),
          const SizedBox(height: 56),
          _Stats(data: data),
        ],
      ),
    );
  }
}

class _Stats extends StatelessWidget {
  const _Stats({required this.data});
  final PortfolioData data;

  @override
  Widget build(BuildContext context) {
    final items = <(double, int, String, String)>[
      (data.profile.yearsOfExperience(), 1, '+', context.s.statYears),
      (
        (data.featured.length + data.others.length).toDouble(),
        0,
        '',
        context.s.statProjects,
      ),
      (data.ebooks.totalParts.toDouble(), 0, '', context.s.statEbookParts),
      (data.certificates.all.length.toDouble(), 0, '', context.s.statCerts),
    ];
    return Reveal(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(RadiusSource.lg),
          border: Border.all(color: ColorSource.border),
        ),
        child: LayoutBuilder(
          builder: (context, c) {
            final cols = c.maxWidth < 600 ? 2 : 4;
            final w = (c.maxWidth - 24) / cols;
            return Wrap(
              runSpacing: 20,
              children: [
                for (final it in items)
                  SizedBox(
                    width: w,
                    child: Column(
                      children: [
                        CountUp(
                          value: it.$1,
                          decimals: it.$2,
                          suffix: it.$3,
                          style: TextSource.h1(
                            context,
                          ).copyWith(color: ColorSource.textPrimary),
                        ),
                        const SizedBox(height: 4),
                        Text(it.$4, style: TextSource.caption()),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
