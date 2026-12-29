import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio_web/app/router.dart';
import 'package:portfolio_web/data/portfolio_data.dart';
import 'package:portfolio_web/page/portfolio/widget/project_card.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/util/icon_map.dart';
import 'package:portfolio_web/util/launcher.dart';
import 'package:portfolio_web/widget/app_button.dart';
import 'package:portfolio_web/widget/page_container.dart';
import 'package:portfolio_web/widget/reveal.dart';
import 'package:portfolio_web/widget/section_heading.dart';
import 'package:portfolio_web/widget/skills_board.dart';

class FeaturedTeaser extends StatelessWidget {
  const FeaturedTeaser({super.key, required this.data});
  final PortfolioData data;

  @override
  Widget build(BuildContext context) {
    final items =
        ([...data.featured]
              ..sort((a, b) => (b.hasImages ? 1 : 0) - (a.hasImages ? 1 : 0)))
            .take(6)
            .toList();
    return PageContainer(
      padding: EdgeInsets.fromLTRB(
        Responsive.gutter(context),
        Responsive.sectionGap(context),
        Responsive.gutter(context),
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(
            label: 'Portofolio',
            title: 'Proyek unggulan',
            subtitle:
                'Sebagian proyek yang paling menggambarkan pekerjaan saya. Klik kartu untuk melihat peran dan kontribusinya.',
            trailing: AppButton(
              label: 'Lihat semua proyek',
              kind: ButtonKind.secondary,
              trailingArrow: true,
              onTap: () => context.go(AppRoute.portfolio),
            ),
          ),
          const SizedBox(height: 36),
          LayoutBuilder(
            builder: (context, c) {
              final cols = c.maxWidth > 1000 ? 3 : (c.maxWidth > 640 ? 2 : 1);
              final w = (c.maxWidth - (cols - 1) * 24) / cols;
              return Wrap(
                spacing: 24,
                runSpacing: 24,
                children: [
                  for (var i = 0; i < items.length; i++)
                    SizedBox(
                      width: w,
                      height: 500,
                      child: Reveal(
                        delay: Reveal.stagger(i % cols),
                        child: ProjectCard(project: items[i], hero: false),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key, required this.data});
  final PortfolioData data;

  @override
  Widget build(BuildContext context) => PageContainer(
    padding: EdgeInsets.fromLTRB(
      Responsive.gutter(context),
      Responsive.sectionGap(context),
      Responsive.gutter(context),
      0,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          label: 'Teknologi',
          title: 'Yang saya gunakan, sesuai tingkat penguasaan',
          subtitle:
              'Dibedakan agar jujur: yang dipakai sehari-hari di pekerjaan, yang pernah dipakai di proyek tertentu, dan yang masih dasar.',
        ),
        const SizedBox(height: 32),
        SkillsBoard(skills: data.skills),
      ],
    ),
  );
}

class ContactCta extends StatelessWidget {
  const ContactCta({super.key, required this.data});
  final PortfolioData data;

  @override
  Widget build(BuildContext context) {
    final p = data.profile;
    return PageContainer(
      padding: EdgeInsets.fromLTRB(
        Responsive.gutter(context),
        Responsive.sectionGap(context),
        Responsive.gutter(context),
        0,
      ),
      child: Reveal(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(
            Responsive.value(
              context,
              mobile: 28.0,
              tablet: 44.0,
              desktop: 64.0,
            ),
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(RadiusSource.xl),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                ColorSource.accent.withValues(alpha: 0.22),
                ColorSource.surface,
                ColorSource.sky.withValues(alpha: 0.12),
              ],
            ),
            border: Border.all(color: ColorSource.borderStrong),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('MARI BERKOLABORASI', style: TextSource.label()),
              const SizedBox(height: 14),
              Text(
                'Punya aplikasi mobile yang ingin dibangun atau dirawat?',
                style: TextSource.h1(context),
              ),
              const SizedBox(height: 14),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Text(
                  'Saya terbuka untuk peluang sebagai Flutter Developer atau Android Developer. Hubungi saya lewat email atau WhatsApp.',
                  style: TextSource.lead(context),
                ),
              ),
              const SizedBox(height: 30),
              Wrap(
                spacing: 14,
                runSpacing: 14,
                children: [
                  AppButton(
                    label: p.contact('Email')?.value ?? 'Email',
                    icon: Icons.mail_outline_rounded,
                    onTap: () => openUrl(p.contact('Email')?.url ?? ''),
                  ),
                  AppButton(
                    label: 'WhatsApp',
                    icon: iconFromName('chat'),
                    kind: ButtonKind.secondary,
                    onTap: () => openUrl(p.contact('WhatsApp')?.url ?? ''),
                  ),
                  AppButton(
                    label: 'LinkedIn',
                    icon: iconFromName('business_center'),
                    kind: ButtonKind.secondary,
                    onTap: () => openUrl(p.contact('LinkedIn')?.url ?? ''),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
