import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

/// Membuka tautan eksternal (tab baru di web). Mengembalikan false bila gagal.
Future<bool> openUrl(String url) async {
  final uri = Uri.tryParse(url);
  if (uri == null) return false;
  try {
    return await launchUrl(
      uri,
      webOnlyWindowName: uri.scheme == 'mailto' ? '_self' : '_blank',
    );
  } catch (e) {
    debugPrint('Gagal membuka $url: $e');
    return false;
  }
}
