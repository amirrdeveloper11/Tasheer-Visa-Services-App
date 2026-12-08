import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import '../../../core/utils/field_messages.dart';
import '../../../core/widgets/empty_state.dart';
import '../domain/app_notification.dart';
import 'notifications_provider.dart';

IconData _iconFor(NotificationType t) => switch (t) {
      NotificationType.booking => Icons.event_available_outlined,
      NotificationType.tracking => Icons.track_changes,
      NotificationType.passport => Icons.menu_book_outlined,
      NotificationType.info => Icons.info_outline,
    };

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final p = context.watch<NotificationsProvider>();
    final items = p.items;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.notificationsTitle),
        actions: [
          TextButton(
            onPressed: p.unreadCount == 0 ? null : p.markAllRead,
            child: Text(l10n.markAllRead),
          ),
        ],
      ),
      body: items.isEmpty
          ? EmptyState(
              icon: Icons.notifications_off_outlined,
              message: l10n.noNotifications)
          : ResponsiveBody(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                itemCount: items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: AppSpacing.sm),
                itemBuilder: (_, i) {
                  final n = items[i];
                  final unread = !p.isRead(n.id);
                  return Card(
                    child: ListTile(
                      leading: Icon(_iconFor(n.type)),
                      title: Text(n.title.resolve(lang),
                          style: TextStyle(
                              fontWeight:
                                  unread ? FontWeight.w700 : FontWeight.w400)),
                      subtitle: Text(
                          '${n.body.resolve(lang)}\n${formatDate(context, n.createdAt)}'),
                      isThreeLine: true,
                      trailing: unread
                          ? Icon(Icons.circle,
                              size: 10,
                              color: Theme.of(context).colorScheme.primary)
                          : null,
                      onTap: () => p.markRead(n.id),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
