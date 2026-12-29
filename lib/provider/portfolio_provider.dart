import 'package:flutter/foundation.dart';
import 'package:portfolio_web/data/portfolio_data.dart';
import 'package:portfolio_web/data/portfolio_repository.dart';

enum LoadStatus { loading, ready, error }

class PortfolioProvider extends ChangeNotifier {
  PortfolioProvider(this._repository);
  final PortfolioRepository _repository;

  LoadStatus status = LoadStatus.loading;
  PortfolioData? _data;
  Object? error;

  PortfolioData get data => _data!;
  bool get isReady => status == LoadStatus.ready;

  Future<void> load() async {
    try {
      _data = await _repository.load();
      status = LoadStatus.ready;
    } catch (e, s) {
      error = e;
      status = LoadStatus.error;
      debugPrint('Gagal memuat data portofolio: $e\n$s');
    }
    notifyListeners();
  }
}
