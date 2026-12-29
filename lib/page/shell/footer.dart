import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio_web/page/shell/nav_bar.dart';
import 'package:portfolio_web/provider/portfolio_provider.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/util/icon_map.dart';
import 'package:portfolio_web/util/launcher.dart';
import 'package:portfolio_web/widget/app_button.dart';
import 'package:portfolio_web/widget/page_container.dart';
import 'package:portfolio_web/widget/pressable.dart';
import 'package:provider/provider.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<PortfolioProvider>();
    if (!p.isReady) return const SizedBox(height: 80);
    final profile = p.data.profile;
    final navEntries = navEntriesFor(context.s);
    final mobile = Responsive.isMobile(context);
    final contacts = Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final c in profile.contacts)
          SocialIconButton(
            icon: iconFromName(c.icon),
            tooltip: '${c.label}: ${c.value}',
            onTap: () => openUrl(c.url),
          ),
      ],
    );
    final links = Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        for (final e in navEntries)
          Pressable(
            onTap: () => context.go(e.path),
            borderRadius: 8,
            builder: (c, hover, _) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Text(
                e.label,
                style: TextSource.small(context).copyWith(
                  color: hover ? ColorSource.accent : ColorSource.textSecondary,
                ),
              ),
            ),
          ),
      ],
    );
    return Container(
      margin: EdgeInsets.only(top: Responsive.sectionGap(context)),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: ColorSource.border)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: PageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (mobile) ...[
              Text(profile.name, style: TextSource.h3(context)),
              const SizedBox(height: 4),
              Text(
                '${profile.title} | ${profile.headline}',
                style: TextSource.small(context),
              ),
              const SizedBox(height: 20),
              contacts,
              const SizedBox(height: 20),
              links,
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(profile.name, style: TextSource.h3(context)),
                        const SizedBox(height: 4),
                        Text(
                          '${profile.title} | ${profile.headline}',
                          style: TextSource.small(context),
                        ),
                        const SizedBox(height: 20),
                        links,
                      ],
                    ),
                  ),
                  contacts,
                ],
              ),
            const SizedBox(height: 28),
            Text(
              '© ${DateTime.now().year} ${profile.name}. ${context.s.madeWith}.',
              style: TextSource.caption(),
            ),
          ],
        ),
      ),
    );
  }
}
