/// Bahasa yang didukung situs. [code] juga menjadi nama folder data
/// (assets/data/<code>/) dan kunci penyimpanan pilihan pengguna.
enum AppLang {
  id('id', 'ID', 'Bahasa Indonesia'),
  en('en', 'EN', 'English');

  const AppLang(this.code, this.shortLabel, this.nativeName);
  final String code;
  final String shortLabel;
  final String nativeName;

  /// Kode bahasa browser (mis. 'en', 'id', 'en-US') -> bahasa yang didukung.
  /// Selain Inggris dan Indonesia, kembali ke Indonesia.
  static AppLang fromCode(String? code) {
    final c = (code ?? '').toLowerCase().split(RegExp('[-_]')).first;
    return c == 'en' ? AppLang.en : AppLang.id;
  }
}
