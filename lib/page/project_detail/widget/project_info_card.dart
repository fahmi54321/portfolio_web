import 'package:flutter/material.dart';
import 'package:portfolio_web/model/project.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/dimens.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/util/icon_map.dart';
import 'package:portfolio_web/util/launcher.dart';
import 'package:portfolio_web/widget/app_button.dart';
import 'package:portfolio_web/widget/reveal.dart';

/// Kartu fakta proyek: klien, periode, peran, stack, dan tautan store.
class ProjectInfoCard extends StatelessWidget {
  const ProjectInfoCard({super.key, required this.project});
  final Project project;

  @override
  Widget build(BuildContext context) {
    final rows = <(String, String)>[
      ('Klien', project.client),
      if (project.period.isNotEmpty) ('Periode', project.period),
      if (project.role.isNotEmpty) ('Peran', project.role),
      ('Platform', project.platform),
      if (project.language != null) ('Bahasa', project.language!),
      if (project.flutter != null) ('Versi Flutter', project.flutter!),
      if (project.state != null) ('State management', project.state!),
      if (project.architecture != null && project.architecture!.isNotEmpty)
        ('Arsitektur', project.architecture!),
      if (project.model != null) ('Model', project.model!),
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
            Text('INFORMASI PROYEK', style: TextSource.label()),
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
