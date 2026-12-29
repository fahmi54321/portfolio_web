import 'package:flutter/widgets.dart';

/// Membagikan offset scroll halaman aktif ke widget lain (nav, reveal, dst.)
/// tanpa perlu satu ScrollController global.
class ScrollScope extends InheritedWidget {
  const ScrollScope({
    super.key,
    required this.offset,
    required this.progress,
    required super.child,
  });

  final ValueNotifier<double> offset;

  /// 0..1, posisi scroll terhadap panjang halaman.
  final ValueNotifier<double> progress;

  static ScrollScope? maybeOf(BuildContext c) =>
      c.dependOnInheritedWidgetOfExactType<ScrollScope>();

  @override
  bool updateShouldNotify(ScrollScope old) =>
      old.offset != offset || old.progress != progress;
}
