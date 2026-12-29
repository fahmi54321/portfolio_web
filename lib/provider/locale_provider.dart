import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/widgets.dart';
import 'package:portfolio_web/resource/app_lang.dart';
import 'package:portfolio_web/resource/strings.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Bahasa aktif situs. Urutan penentuan saat pertama dibuka:
/// pilihan tersimpan (localStorage) -> bahasa browser (en/id) -> Indonesia.
class LocaleProvider extends ChangeNotifier {
  LocaleProvider._(this._lang, this._prefs);

  static const _key = 'lang';

  /// [prefs] bisa diinjeksi untuk test (SharedPreferences.setMockInitialValues).
  static Future<LocaleProvider> create({SharedPreferences? prefs}) async {
    SharedPreferences? p = prefs;
    try {
      p ??= await SharedPreferences.getInstance();
    } catch (e) {
      // Penyimpanan diblokir (mis. mode privat): tetap jalan tanpa persistensi.
      debugPrint('Penyimpanan bahasa tidak tersedia: $e');
    }
    final saved = p?.getString(_key);
    final lang = saved != null
        ? AppLang.fromCode(saved)
        : AppLang.fromCode(PlatformDispatcher.instance.locale.languageCode);
    return LocaleProvider._(lang, p);
  }

  final SharedPreferences? _prefs;
  AppLang _lang;

  AppLang get lang => _lang;
  AppStrings get strings => AppStrings.of(_lang);

  Future<void> setLang(AppLang value) async {
    if (value == _lang) return;
    _lang = value;
    notifyListeners();
    await _prefs?.setString(_key, value.code);
  }

  void toggle() => setLang(_lang == AppLang.id ? AppLang.en : AppLang.id);
}

extension AppStringsContext on BuildContext {
  /// Teks UI pada bahasa aktif. Hanya untuk dipanggil di dalam `build`
  /// (mendengarkan perubahan bahasa).
  AppStrings get s => watch<LocaleProvider>().strings;

  /// Untuk dipanggil di luar `build` (event handler, fungsi statis `show`).
  AppStrings get sRead => read<LocaleProvider>().strings;
}
