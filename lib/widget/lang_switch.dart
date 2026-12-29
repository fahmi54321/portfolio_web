import 'package:flutter/material.dart';
import 'package:portfolio_web/provider/locale_provider.dart';
import 'package:portfolio_web/resource/app_lang.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/motion.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/widget/pressable.dart';
import 'package:provider/provider.dart';

/// Pengalih bahasa ID | EN berbentuk pil, selaras dengan pil navigasi.
class LangSwitch extends StatelessWidget {
  const LangSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final current = context.watch<LocaleProvider>().lang;
    return Semantics(
      container: true,
      label: context.s.switchLanguage,
      child: Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(RadiusSource.full),
          border: Border.all(color: ColorSource.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final l in AppLang.values)
              _Segment(
                lang: l,
                selected: l == current,
                onTap: () => context.read<LocaleProvider>().setLang(l),
              ),
          ],
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.lang,
    required this.selected,
    required this.onTap,
  });
  final AppLang lang;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: lang.nativeName,
      child: Pressable(
        onTap: onTap,
        borderRadius: RadiusSource.full,
        semanticLabel: lang.nativeName,
        builder: (context, hover, pressed) => AnimatedContainer(
          duration: Motion.base,
          width: 38,
          height: 30,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: selected ? ColorSource.accentGradient : null,
            borderRadius: BorderRadius.circular(RadiusSource.full),
          ),
          child: Text(
            lang.shortLabel,
            style: TextSource.nav().copyWith(
              fontSize: 13,
              color: selected
                  ? ColorSource.onAccent
                  : (hover
                        ? ColorSource.textPrimary
                        : ColorSource.textSecondary),
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
