import 'package:flutter/material.dart';
import 'package:portfolio_web/resource/color_source.dart';
import 'package:portfolio_web/resource/strings.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

/// Catatan konfirmasi dari field `todo` pada JSON. Hanya tampil bila dijalankan dengan
/// --dart-define=SHOW_TODO=true, sehingga tidak bocor ke pengunjung.
class TodoNote extends StatelessWidget {
  const TodoNote(this.items, {super.key});
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    if (!AppStrings.showTodo || items.isEmpty) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: ColorSource.warning.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ColorSource.warning.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.s.todoTitle,
            style: TextSource.label(color: ColorSource.warning),
          ),
          const SizedBox(height: 6),
          for (final t in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                '• $t',
                style: TextSource.small(
                  context,
                ).copyWith(color: ColorSource.warning),
              ),
            ),
        ],
      ),
    );
  }
}
