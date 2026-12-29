class AssetSource {
  AssetSource._();

  /// Konten portofolio per bahasa: `assets/data/{kode}/{file}.json`
  static String dataProfile(String lang) => 'assets/data/$lang/profile.json';
  static String dataExperience(String lang) =>
      'assets/data/$lang/experience.json';
  static String dataSkills(String lang) => 'assets/data/$lang/skills.json';
  static String dataProjects(String lang) => 'assets/data/$lang/projects.json';
  static String dataEbooks(String lang) => 'assets/data/$lang/ebooks.json';
  static String dataCertificates(String lang) =>
      'assets/data/$lang/certificates.json';
}
