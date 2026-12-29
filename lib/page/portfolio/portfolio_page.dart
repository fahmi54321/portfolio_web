import 'package:flutter/material.dart';
import 'package:portfolio_web/page/portfolio/widget/project_card.dart';
import 'package:portfolio_web/page/shell/page_scaffold.dart';
import 'package:portfolio_web/provider/portfolio_provider.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/widget/page_container.dart';
import 'package:portfolio_web/widget/pressable.dart';
import 'package:portfolio_web/widget/reveal.dart';
import 'package:portfolio_web/widget/section_heading.dart';
import 'package:portfolio_web/widget/sliver_content.dart';
import 'package:provider/provider.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  String _filter = 'Semua';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PortfolioProvider>();
    if (!provider.isReady) return const SizedBox.shrink();
    final data = provider.data;
    final platforms = [
      'Semua',
      ...{for (final p in data.others) p.platform},
    ];
    final others = _filter == 'Semua'
        ? data.others
        : data.others.where((p) => p.platform == _filter).toList();
    final gap = Responsive.sectionGap(context);

    Widget gridPad(Widget sliver) => SliverContent(sliver: sliver);

    return PageScaffold(
      slivers: [
        SliverToBoxAdapter(
          child: PageContainer(
            padding: EdgeInsets.fromLTRB(
              Responsive.gutter(context),
              48,
              Responsive.gutter(context),
              0,
            ),
            child: SectionHeading(
              large: true,
              label: 'Portofolio',
              title: 'Proyek yang pernah saya kerjakan',
              subtitle:
                  'Aplikasi mobile untuk BUMN dan instansi pemerintah: dari proyek unggulan (studi kasus) hingga proyek ringkas dan proyek pribadi. Pilih salah satu untuk melihat peran, kontribusi, dan teknologinya.',
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: PageContainer(
            padding: EdgeInsets.fromLTRB(
              Responsive.gutter(context),
              28,
              Responsive.gutter(context),
              0,
            ),
            child: Reveal(
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _Stat('${data.featured.length}', 'unggulan'),
                  _Stat('${data.others.length}', 'proyek lain'),
                  _Stat('${data.personal.length}', 'proyek pribadi'),
                ],
              ),
            ),
          ),
        ),
        _subHeading(
          context,
          'Proyek Unggulan',
          'Dijelaskan lengkap: peran, kontribusi, fitur, dan teknologi.',
          gap * 0.6,
        ),
        gridPad(
          SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 400,
              mainAxisExtent: 500,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
            ),
            itemCount: data.featured.length,
            itemBuilder: (c, i) => Reveal(
              delay: Reveal.stagger(i % 3),
              child: ProjectCard(project: data.featured[i]),
            ),
          ),
        ),
        _subHeading(
          context,
          'Proyek Lainnya',
          'Ringkas: klien, periode, peran, dan teknologi.',
          gap * 0.8,
        ),
        SliverToBoxAdapter(
          child: PageContainer(
            padding: EdgeInsets.fromLTRB(
              Responsive.gutter(context),
              0,
              Responsive.gutter(context),
              20,
            ),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final f in platforms)
                  _FilterChip(
                    label: f,
                    selected: f == _filter,
                    onTap: () => setState(() => _filter = f),
                  ),
              ],
            ),
          ),
        ),
        gridPad(
          SliverGrid.builder(
            key: ValueKey(_filter),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 420,
              mainAxisExtent: 128,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: others.length,
            itemBuilder: (c, i) => Reveal(
              key: ValueKey('${_filter}_${others[i].id}'),
              delay: Reveal.stagger(i % 3, stepMs: 60),
              dy: 18,
              child: ProjectTile(project: others[i]),
            ),
          ),
        ),
        _subHeading(
          context,
          'Proyek Pribadi dan Pembelajaran',
          'Aplikasi demo Machine Learning dan Deep Learning. Dipisahkan dari proyek klien agar tidak terbaca sebagai pengalaman kerja.',
          gap * 0.8,
        ),
        gridPad(
          SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 420,
              mainAxisExtent: 128,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: data.personal.length,
            itemBuilder: (c, i) => Reveal(
              delay: Reveal.stagger(i % 3, stepMs: 60),
              dy: 18,
              child: ProjectTile(project: data.personal[i]),
            ),
          ),
        ),
      ],
    );
  }

  Widget _subHeading(
    BuildContext context,
    String title,
    String subtitle,
    double top,
  ) => SliverToBoxAdapter(
    child: PageContainer(
      padding: EdgeInsets.fromLTRB(
        Responsive.gutter(context),
        top,
        Responsive.gutter(context),
        24,
      ),
      child: Reveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextSource.h2(context)),
            const SizedBox(height: 8),
            Text(subtitle, style: TextSource.bodyM(context)),
          ],
        ),
      ),
    ),
  );
}

class _Stat extends StatelessWidget {
  const _Stat(this.value, this.label);
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.04),
      borderRadius: BorderRadius.circular(RadiusSource.full),
      border: Border.all(color: ColorSource.border),
    ),
    child: Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$value ',
            style: TextSource.h4(context).copyWith(color: ColorSource.accent),
          ),
          TextSpan(text: label, style: TextSource.small(context)),
        ],
      ),
    ),
  );
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Pressable(
    onTap: onTap,
    borderRadius: RadiusSource.full,
    builder: (c, hover, _) => AnimatedContainer(
      duration: Motion.base,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      decoration: BoxDecoration(
        gradient: selected ? ColorSource.accentGradient : null,
        color: selected
            ? null
            : (hover
                  ? Colors.white.withValues(alpha: 0.09)
                  : Colors.white.withValues(alpha: 0.04)),
        borderRadius: BorderRadius.circular(RadiusSource.full),
        border: Border.all(
          color: selected ? Colors.transparent : ColorSource.border,
        ),
      ),
      child: Text(
        label,
        style: TextSource.body(
          13.5,
          color: selected ? ColorSource.onAccent : ColorSource.textSecondary,
          wght: 600,
          h: 1.2,
        ),
      ),
    ),
  );
}
