import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../appointments/presentation/booking_provider.dart';
import '../../notifications/presentation/notifications_provider.dart';

class _Action {
  const _Action(this.icon, this.label, this.onTap, {this.badge = 0});

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final int badge;
}

/// Six service shortcuts in a responsive grid (3 per row on phones).
class HomeQuickActions extends StatelessWidget {
  const HomeQuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final unread =
        context.select<NotificationsProvider, int>((p) => p.unreadCount);
    final actions = <_Action>[
      _Action(Icons.event_available_outlined, l10n.bookButton, () {
        context.read<BookingProvider>().start();
        context.push('/booking');
      }),
      _Action(Icons.track_changes, l10n.trackingTitle,
          () => context.push('/tracking')),
      _Action(Icons.support_agent_outlined, l10n.inquiryTitle,
          () => context.push('/inquiry')),
      _Action(Icons.menu_book_outlined, l10n.passportTitle,
          () => context.push('/passport')),
      _Action(Icons.receipt_long_outlined, l10n.feesTitle,
          () => context.push('/fees')),
      _Action(Icons.notifications_outlined, l10n.notificationsTitle,
          () => context.push('/notifications'),
          badge: unread),
    ];
    return LayoutBuilder(
      builder: (context, c) {
        const gap = AppSpacing.sm + 4;
        final perRow = c.maxWidth >= 560 ? 6 : 3;
        final width = (c.maxWidth - gap * (perRow - 1)) / perRow;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final a in actions)
              SizedBox(width: width, child: _ActionTile(action: a)),
          ],
        );
      },
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.action});

  final _Action action;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: action.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
              vertical: AppSpacing.md, horizontal: AppSpacing.xs),
          child: Column(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                    color: scheme.primaryContainer, shape: BoxShape.circle),
                child: Badge(
                  isLabelVisible: action.badge > 0,
                  label: Text('${action.badge}'),
                  child: Icon(action.icon, color: scheme.onPrimaryContainer),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(action.label,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium),
            ],
          ),
        ),
      ),
    );
  }
}
