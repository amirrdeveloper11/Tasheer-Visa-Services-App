import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../localization/l10n_extension.dart';
import '../services/demo_data_reset_service.dart';

Future<void> showInfoDialog(BuildContext context, String title, String body) =>
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(child: Text(body)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: Text(ctx.l10n.done)),
        ],
      ),
    );

Future<void> showAboutDemoDialog(BuildContext context) =>
    showInfoDialog(context, context.l10n.aboutTitle, context.l10n.aboutBody);

Future<void> showPrivacyDialog(BuildContext context) => showInfoDialog(
    context, context.l10n.privacyTitle, context.l10n.privacyBody);

/// Confirms, wipes all demo data, and returns to the splash screen.
Future<void> confirmAndResetDemoData(BuildContext context) async {
  final l10n = context.l10n;
  final service = context.read<DemoDataResetService>();
  final router = GoRouter.of(context);
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      icon: const Icon(Icons.delete_outline, size: 32),
      title: Text(l10n.resetTitle),
      content: Text(l10n.resetBody),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel)),
        FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.resetAction)),
      ],
    ),
  );
  if (ok != true) return;
  await service.resetAll();
  router.go('/');
}
