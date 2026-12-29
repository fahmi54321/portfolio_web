import 'package:flutter/material.dart';
import 'package:portfolio_web/model/project.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/util/icon_map.dart';
import 'package:portfolio_web/util/launcher.dart';
import 'package:portfolio_web/widget/app_button.dart';
import 'package:portfolio_web/widget/reveal.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

/// Kartu fakta proyek: klien, periode, peran, stack, dan tautan store.
class ProjectInfoCard extends StatelessWidget {
  const ProjectInfoCard({super.key, required this.project});
  final Project project;

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final rows = <(String, String)>[
      (s.infoClient, project.client),
      if (project.period.isNotEmpty) (s.infoPeriod, project.period),
      if (project.role.isNotEmpty) (s.infoRole, project.role),
      (s.infoPlatform, project.platform),
      if (project.language != null) (s.infoLanguage, project.language!),
      if (project.flutter != null) (s.infoFlutter, project.flutter!),
      if (project.state != null) (s.infoState, project.state!),
      if (project.architecture != null && project.architecture!.isNotEmpty)
        (s.infoArchitecture, project.architecture!),
      if (project.model != null) (s.infoModel, project.model!),
    ];
    return Reveal(
      delay: const Duration(milliseconds: 100),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: ColorSource.surface,
          borderRadius: BorderRadius.circular(RadiusSource.lg),
          border: Border.all(color: ColorSource.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.infoTitle, style: TextSource.label()),
            const SizedBox(height: 16),
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) const Divider(height: 22, color: ColorSource.border),
              Text(rows[i].$1, style: TextSource.caption()),
              const SizedBox(height: 3),
              Text(
                rows[i].$2,
                style: TextSource.body(
                  14.5,
                  color: ColorSource.textPrimary,
                  wght: 500,
                  h: 1.45,
                ),
              ),
            ],
            if (project.links.isNotEmpty) ...[
              const SizedBox(height: 22),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final l in project.links)
                    AppButton(
                      label: l.label,
                      icon: iconForLink(l.type),
                      kind: ButtonKind.secondary,
                      compact: true,
                      onTap: () => openUrl(l.url),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
