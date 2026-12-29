import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio_web/app/router.dart';
import 'package:portfolio_web/resource/text_source.dart';
import 'package:portfolio_web/widget/app_button.dart';
import 'package:portfolio_web/provider/locale_provider.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key, this.message});
  final String? message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('404', style: TextSource.display(context)),
            const SizedBox(height: 8),
            Text(
              message ?? context.s.notFound,
              style: TextSource.lead(context),
            ),
            const SizedBox(height: 24),
            AppButton(
              label: context.s.backHome,
              onTap: () => context.go(AppRoute.home),
              trailingArrow: true,
            ),
          ],
        ),
      ),
    );
  }
}
