import 'package:flutter/foundation.dart';
import 'package:portfolio_web/data/portfolio_data.dart';
import 'package:portfolio_web/data/portfolio_repository.dart';
import 'package:portfolio_web/provider/locale_provider.dart';
import 'package:portfolio_web/resource/app_lang.dart';

enum LoadStatus { loading, ready, error }

class PortfolioProvider extends ChangeNotifier {
  PortfolioProvider(this._repository, this._locale) {
    _locale.addListener(_onLangChanged);
  }
  final PortfolioRepository _repository;
  final LocaleProvider _locale;

  LoadStatus status = LoadStatus.loading;
  PortfolioData? _data;
  Object? error;

  PortfolioData get data => _data!;
  bool get isReady => status == LoadStatus.ready;

  Future<void> load() => _load(_locale.lang);

  /// Saat bahasa berganti, data lama tetap tampil sampai data baru siap
  /// (tanpa layar loading), lalu diganti sekaligus.
  void _onLangChanged() => _load(_locale.lang);

  Future<void> _load(AppLang lang) async {
    try {
      final loaded = await _repository.load(lang);
      // Pengguna sudah berganti bahasa lagi saat memuat: abaikan hasil usang.
      if (lang != _locale.lang) return;
      _data = loaded;
      error = null;
      status = LoadStatus.ready;
    } catch (e, s) {
      if (lang != _locale.lang) return;
      error = e;
      // Bila data bahasa sebelumnya masih ada, tetap tampilkan itu.
      if (_data == null) status = LoadStatus.error;
      debugPrint('Gagal memuat data portofolio ($lang): $e\n$s');
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _locale.removeListener(_onLangChanged);
    super.dispose();
  }
}
