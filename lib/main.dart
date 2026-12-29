import 'package:flutter/material.dart';
import 'package:portfolio_web/app/app.dart';
import 'package:portfolio_web/data/portfolio_repository.dart';
import 'package:portfolio_web/provider/locale_provider.dart';
import 'package:portfolio_web/provider/portfolio_provider.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final locale = await LocaleProvider.create();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: locale),
        ChangeNotifierProvider(
          create: (_) =>
              PortfolioProvider(PortfolioRepository(), locale)..load(),
        ),
      ],
      child: const PortfolioApp(),
    ),
  );
}
