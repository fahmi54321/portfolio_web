import 'package:flutter/material.dart';
import 'package:portfolio_web/model/ebook.dart';
import 'package:portfolio_web/page/ebook/widget/series_card.dart';
import 'package:portfolio_web/page/shell/page_scaffold.dart';
import 'package:portfolio_web/provider/portfolio_provider.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/util/launcher.dart';
import 'package:portfolio_web/widget/app_button.dart';
import 'package:portfolio_web/widget/page_container.dart';
import 'package:portfolio_web/widget/reveal.dart';
import 'package:portfolio_web/widget/section_heading.dart';
import 'package:portfolio_web/widget/todo_note.dart';
import 'package:provider/provider.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

class EbookPage extends StatelessWidget {
  const EbookPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PortfolioProvider>();
    if (!provider.isReady) return const SizedBox.shrink();
    final Ebooks ebooks = provider.data.ebooks;
    final gutter = Responsive.gutter(context);
    return PageScaffold(
      slivers: [
        SliverToBoxAdapter(
          child: PageContainer(
            padding: EdgeInsets.fromLTRB(gutter, 48, gutter, 0),
            child: SectionHeading(
              large: true,
              label: context.s.ebookLabel,
              title: context.s.ebookCount(
                ebooks.series.length,
                ebooks.totalParts,
              ),
              subtitle: ebooks.intro,
              trailing: AppButton(
                label: ebooks.store.label,
                icon: Icons.storefront_outlined,
                trailingArrow: true,
                onTap: () => openUrl(ebooks.store.url),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: PageContainer(
            padding: EdgeInsets.fromLTRB(gutter, 40, gutter, 0),
            child: Column(
              children: [
                for (var i = 0; i < ebooks.series.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Reveal(
                      delay: Reveal.stagger(0),
                      child: SeriesCard(series: ebooks.series[i], index: i),
                    ),
                  ),
                TodoNote([
                  ...ebooks.todo,
                  for (final s in ebooks.series) ...s.todo,
                ]),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
