import 'package:flutter/material.dart';
import 'package:portfolio_web/page/home/widget/about_section.dart';
import 'package:portfolio_web/page/home/widget/hero_section.dart';
import 'package:portfolio_web/page/home/widget/home_sections.dart';
import 'package:portfolio_web/page/shell/page_scaffold.dart';
import 'package:portfolio_web/provider/portfolio_provider.dart';
import 'package:portfolio_web/widget/marquee.dart';
import 'package:portfolio_web/widget/todo_note.dart';
import 'package:portfolio_web/widget/page_container.dart';
import 'package:provider/provider.dart';

/// Halaman "Saya": hero, tentang, fokus kerja, proyek unggulan, teknologi, kontak.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PortfolioProvider>();
    if (!provider.isReady) return const SizedBox.shrink();
    final data = provider.data;
    return PageScaffold(
      slivers: [
        SliverToBoxAdapter(child: HeroSection(data: data)),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 48),
            child: TechMarquee(items: data.skills.marquee),
          ),
        ),
        SliverToBoxAdapter(child: AboutSection(data: data)),
        SliverToBoxAdapter(child: FeaturedTeaser(data: data)),
        SliverToBoxAdapter(child: SkillsSection(data: data)),
        SliverToBoxAdapter(child: ContactCta(data: data)),
        SliverToBoxAdapter(
          child: PageContainer(
            child: Column(
              children: [
                TodoNote(data.profile.todo),
                TodoNote(data.skills.todo),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
