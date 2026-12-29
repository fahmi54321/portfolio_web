import 'package:portfolio_web/model/certificate.dart';
import 'package:portfolio_web/model/ebook.dart';
import 'package:portfolio_web/model/experience.dart';
import 'package:portfolio_web/model/profile.dart';
import 'package:portfolio_web/model/project.dart';
import 'package:portfolio_web/model/skills.dart';

/// Seluruh konten portofolio (statis) yang dibaca dari assets/data/*.json.
class PortfolioData {
  const PortfolioData({
    required this.profile,
    required this.experience,
    required this.skills,
    required this.projects,
    required this.ebooks,
    required this.certificates,
  });

  final Profile profile;
  final Experience experience;
  final Skills skills;
  final List<Project> projects;
  final Ebooks ebooks;
  final Certificates certificates;

  List<Project> byTier(ProjectTier t) =>
      projects.where((p) => p.tier == t).toList();
  List<Project> get featured => byTier(ProjectTier.featured);
  List<Project> get others => byTier(ProjectTier.other);
  List<Project> get personal => byTier(ProjectTier.personal);

  Project? projectById(String id) {
    for (final p in projects) {
      if (p.id == id) return p;
    }
    return null;
  }

  /// Urutan tampil global untuk navigasi sebelumnya/berikutnya di halaman detail.
  List<Project> get ordered => [...featured, ...others, ...personal];
}
