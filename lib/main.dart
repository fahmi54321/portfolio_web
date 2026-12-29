import 'package:flutter/material.dart';
import 'package:portfolio_web/app/app.dart';
import 'package:portfolio_web/data/portfolio_repository.dart';
import 'package:portfolio_web/provider/portfolio_provider.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => PortfolioProvider(PortfolioRepository())..load(),
      child: const PortfolioApp(),
    ),
  );
}
