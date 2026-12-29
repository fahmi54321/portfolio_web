import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/app/app.dart';
import 'package:portfolio_web/data/portfolio_repository.dart';
import 'package:portfolio_web/provider/locale_provider.dart';
import 'package:portfolio_web/provider/portfolio_provider.dart';
import 'package:portfolio_web/resource/app_lang.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Muat font asli agar ukuran teks (dan tata letak nav) sama dengan produksi.
Future<void> _loadFonts() async {
  for (final (family, path) in [
    ('Inter', 'assets/fonts/Inter.ttf'),
    ('SpaceGrotesk', 'assets/fonts/SpaceGrotesk.ttf'),
  ]) {
    final loader = FontLoader(family)..addFont(rootBundle.load(path));
    await loader.load();
  }
}

/// Memajukan waktu animasi sambil memberi waktu nyata untuk decode gambar dan
/// pemuatan aset (precacheImage tidak selesai di fake-async).
Future<void> _settle(WidgetTester tester, int frames) async {
  for (var i = 0; i < frames; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 25)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Menunggu sampai [finder] muncul (maks. ~10 detik waktu nyata).
Future<void> _settleUntil(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 400 && finder.evaluate().isEmpty; i++) {
    await _settle(tester, 1);
  }
}

Future<LocaleProvider> _pump(
  WidgetTester tester, {
  Size size = const Size(1400, 2400),
}) async {
  await _loadFonts();
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final locale = await LocaleProvider.create();
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: locale),
        ChangeNotifierProvider(
          create: (_) => PortfolioProvider(
            PortfolioRepository(bundle: PlatformAssetBundle()),
            locale,
          )..load(),
        ),
      ],
      child: const PortfolioApp(),
    ),
  );
  // Biarkan intro, animasi, dan pemuatan aset selesai.
  await _settle(tester, 40);
  return locale;
}

void main() {
  setUp(SharedPreferences.resetStatic);

  testWidgets('beralih ID -> EN mengganti teks UI dan konten data', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'lang': 'id'});
    final locale = await _pump(tester);
    await _settleUntil(tester, find.text('HALO, SAYA'));

    expect(find.text('Sertifikasi'), findsWidgets);
    expect(find.text('HALO, SAYA'), findsOneWidget);
    expect(
      find.textContaining('Membangun aplikasi mobile untuk BUMN'),
      findsOneWidget,
    );

    await tester.tap(find.text('EN'));
    await _settleUntil(tester, find.text("HELLO, I'M"));

    expect(locale.lang, AppLang.en);
    expect(find.text('Certifications'), findsWidgets);
    expect(find.text("HELLO, I'M"), findsOneWidget);
    expect(find.text('HALO, SAYA'), findsNothing);
    expect(
      find.textContaining('Building mobile apps for state-owned'),
      findsOneWidget,
    );
    expect(find.textContaining('Membangun aplikasi mobile'), findsNothing);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('lang'), 'en');

    await tester.tap(find.text('ID'));
    await _settleUntil(tester, find.text('HALO, SAYA'));
    expect(find.text('HALO, SAYA'), findsOneWidget);

    // Lepas semua timer/animasi agar test bersih.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('bahasa tersimpan EN dipakai saat pertama dibuka', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'lang': 'en'});
    await _pump(tester);
    await _settleUntil(tester, find.text("HELLO, I'M"));
    expect(find.text("HELLO, I'M"), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  // Label EN lebih panjang dan ada pengalih bahasa: nav tidak boleh overflow.
  // (Overflow RenderFlex membuat test gagal.)
  for (final lang in ['id', 'en']) {
    for (final w in [1100.0, 1280.0, 768.0, 390.0, 320.0]) {
      testWidgets('nav tanpa overflow: $lang @ ${w.toInt()}px', (tester) async {
        SharedPreferences.setMockInitialValues({'lang': lang});
        await _pump(tester, size: Size(w, 2400));
        await _settleUntil(
          tester,
          find.text(lang == 'en' ? "HELLO, I'M" : 'HALO, SAYA'),
        );
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(seconds: 1));
      });
    }
  }
}
