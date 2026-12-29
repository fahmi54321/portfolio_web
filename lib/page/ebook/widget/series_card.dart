import 'package:flutter/material.dart';
import 'package:portfolio_web/model/ebook.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/util/launcher.dart';
import 'package:portfolio_web/widget/app_button.dart';
import 'package:portfolio_web/widget/app_image.dart';
import 'package:portfolio_web/widget/lightbox.dart';
import 'package:portfolio_web/widget/pressable.dart';
import 'package:portfolio_web/widget/tech_chip.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

/// Satu seri e-book: tumpukan sampul yang melebar saat hover, deskripsi, dan daftar bagian yang bisa dibuka.
class SeriesCard extends StatefulWidget {
  const SeriesCard({super.key, required this.series, required this.index});
  final EbookSeries series;
  final int index;

  @override
  State<SeriesCard> createState() => _SeriesCardState();
}

class _SeriesCardState extends State<SeriesCard> {
  bool _open = false;
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.series;
    final mobile = Responsive.isMobile(context);
    final fan = MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: _CoverFan(parts: s.parts, spread: _hover || _open),
    );
    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '${context.s.seriesWord} ${(widget.index + 1).toString().padLeft(2, '0')}',
              style: TextSource.label(),
            ),
            const SizedBox(width: 10),
            TechChip(
              context.s.partsCount(s.parts.length),
              style: ChipStyle.outline,
              small: true,
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          s.title,
          style: TextSource.h2(
            context,
          ).copyWith(fontSize: Responsive.fluid(context, 24, 32)),
        ),
        const SizedBox(height: 10),
        Text(s.description, style: TextSource.bodyM(context)),
        const SizedBox(height: 20),
        AppButton(
          label: _open
              ? context.s.hideParts
              : context.s.showParts(s.parts.length),
          kind: ButtonKind.secondary,
          compact: true,
          icon: _open ? Icons.expand_less_rounded : Icons.expand_more_rounded,
          onTap: () => setState(() => _open = !_open),
        ),
      ],
    );
    return Container(
      padding: EdgeInsets.all(mobile ? 20 : 32),
      decoration: BoxDecoration(
        color: ColorSource.surface,
        borderRadius: BorderRadius.circular(RadiusSource.xl),
        border: Border.all(
          color: _hover
              ? ColorSource.accent.withValues(alpha: 0.4)
              : ColorSource.border,
        ),
      ),
      child: Column(
        children: [
          mobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(child: fan),
                    const SizedBox(height: 24),
                    info,
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(width: 300, child: fan),
                    const SizedBox(width: 40),
                    Expanded(child: info),
                  ],
                ),
          AnimatedSize(
            duration: Motion.d(context, const Duration(milliseconds: 450)),
            curve: Motion.emphasized,
            alignment: Alignment.topCenter,
            child: _open
                ? Padding(
                    padding: const EdgeInsets.only(top: 28),
                    child: Column(
                      children: [
                        for (final p in s.parts) _PartRow(part: p, series: s),
                      ],
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

class _CoverFan extends StatelessWidget {
  const _CoverFan({required this.parts, required this.spread});
  final List<EbookPart> parts;
  final bool spread;

  @override
  Widget build(BuildContext context) {
    final reduce = Motion.reduce(context);
    final show = parts.take(3).toList();
    const w = 130.0;
    const h = w / 0.707;
    final s = spread && !reduce;
    return SizedBox(
      width: 280,
      height: h + 20,
      child: Stack(
        alignment: Alignment.center,
        children: [
          for (var i = show.length - 1; i >= 0; i--)
            AnimatedPositioned(
              duration: Motion.slow,
              curve: Motion.out,
              left:
                  140 -
                  w / 2 +
                  (i == 0 ? 0 : (i == 1 ? (s ? 62 : 24) : (s ? 124 : 48))),
              top: 10 + (i == 0 ? 0 : 6.0 * i),
              width: w,
              child: AnimatedRotation(
                duration: Motion.slow,
                curve: Motion.out,
                turns: (i == 0
                    ? (s ? -0.012 : 0)
                    : (i == 1 ? (s ? 0.025 : 0.01) : (s ? 0.05 : 0.02))),
                child: AnimatedScale(
                  duration: Motion.slow,
                  scale: i == 0 && s ? 1.04 : 1,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.5),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: AspectRatio(
                        aspectRatio: 0.707,
                        child: AppImage(show[i].cover, cacheWidth: 300),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PartRow extends StatelessWidget {
  const _PartRow({required this.part, required this.series});
  final EbookPart part;
  final EbookSeries series;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Pressable(
        onTap: () => openUrl(part.url),
        borderRadius: RadiusSource.md,
        semanticLabel: '${series.title} ${part.label}',
        builder: (c, hover, _) => AnimatedContainer(
          duration: Motion.base,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: hover
                ? ColorSource.surfaceHigh
                : Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(RadiusSource.md),
            border: Border.all(
              color: hover
                  ? ColorSource.accent.withValues(alpha: 0.5)
                  : ColorSource.border,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              InkWell(
                onTap: () => Lightbox.show(
                  context,
                  images: [part.cover],
                  title: '${series.title} · ${part.label}',
                ),
                borderRadius: BorderRadius.circular(6),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: SizedBox(
                    width: 48,
                    child: AspectRatio(
                      aspectRatio: 0.707,
                      child: AppImage(part.cover, cacheWidth: 140),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      part.label,
                      style: TextSource.h4(c).copyWith(fontSize: 15),
                    ),
                    const SizedBox(height: 3),
                    Text(part.description, style: TextSource.small(c)),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Icon(
                Icons.open_in_new_rounded,
                size: 18,
                color: hover ? ColorSource.accent : ColorSource.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
