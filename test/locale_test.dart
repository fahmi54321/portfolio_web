import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/provider/locale_provider.dart';
import 'package:portfolio_web/resource/app_lang.dart';
import 'package:portfolio_web/resource/strings.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(SharedPreferences.resetStatic);

  test('fromCode: en/id (termasuk varian), selain itu kembali ke id', () {
    expect(AppLang.fromCode('en'), AppLang.en);
    expect(AppLang.fromCode('en-US'), AppLang.en);
    expect(AppLang.fromCode('EN_gb'), AppLang.en);
    expect(AppLang.fromCode('id'), AppLang.id);
    expect(AppLang.fromCode('fr'), AppLang.id);
    expect(AppLang.fromCode(null), AppLang.id);
  });

  test('pilihan tersimpan dipakai dan setLang menyimpannya', () async {
    SharedPreferences.setMockInitialValues({'lang': 'en'});
    final p = await LocaleProvider.create();
    expect(p.lang, AppLang.en);
    expect(p.strings.navPortfolio, 'Portfolio');

    var notified = 0;
    p.addListener(() => notified++);
    await p.setLang(AppLang.id);
    expect(p.lang, AppLang.id);
    expect(p.strings.navPortfolio, 'Portofolio');
    expect(notified, 1);

    await p.setLang(AppLang.id); // sama: tidak ada notifikasi
    expect(notified, 1);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('lang'), 'id');
  });

  test('tanpa pilihan tersimpan, mengikuti bahasa browser/perangkat', () async {
    SharedPreferences.setMockInitialValues({});
    final p = await LocaleProvider.create();
    // Locale platform pada test adalah en_US -> en.
    expect(
      p.lang,
      AppLang.fromCode(
        TestWidgetsFlutterBinding
            .instance
            .platformDispatcher
            .locale
            .languageCode,
      ),
    );
  });

  test('string UI terformat benar pada kedua bahasa', () {
    expect(AppStrings.id.certCount(14, 3), '14 sertifikat, 3 topik');
    expect(AppStrings.en.certCount(14, 3), '14 certificates, 3 topics');
    expect(AppStrings.en.showParts(4), 'View 4 parts');
    expect(AppStrings.of(AppLang.en), same(AppStrings.en));
  });
}
