import 'package:flutter/material.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/widget/reveal.dart';

class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.label,
    required this.title,
    this.subtitle,
    this.trailing,
    this.large = false,
  });

  final String label;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Reveal(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 28,
                height: 2,
                decoration: const BoxDecoration(
                  gradient: ColorSource.accentGradient,
                ),
              ),
              const SizedBox(width: 10),
              Text(label.toUpperCase(), style: TextSource.label()),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Reveal(
          delay: const Duration(milliseconds: 80),
          child: Text(
            title,
            style: large ? TextSource.h1(context) : TextSource.h2(context),
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 16),
          Reveal(
            delay: const Duration(milliseconds: 160),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Text(subtitle!, style: TextSource.lead(context)),
            ),
          ),
        ],
      ],
    );
    if (trailing == null) return text;
    return LayoutBuilder(
      builder: (context, c) => c.maxWidth < 700
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [text, const SizedBox(height: 20), trailing!],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(child: text),
                const SizedBox(width: 24),
                trailing!,
              ],
            ),
    );
  }
}
