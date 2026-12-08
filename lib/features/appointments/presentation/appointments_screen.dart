import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/tab_hero.dart';
import 'booking_provider.dart';
import 'widgets/appointment_card.dart';

/// Upcoming / previous demo appointments. [showHero] is false when the
/// screen is pushed as a page with its own app bar.
class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key, this.showHero = true});

  final bool showHero;

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  bool _showUpcoming = true;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.watch<BookingProvider>();
    final items = _showUpcoming ? p.upcoming : p.previous;
    final count = items.isEmpty ? 3 : items.length + 2;
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      itemCount: count,
      itemBuilder: (context, i) {
        if (i == 0) {
          return widget.showHero
              ? TabHero(
                  title: l10n.navAppointments,
                  subtitle: l10n.appointmentsSubtitle)
              : const SizedBox(height: AppSpacing.md);
        }
        if (i == 1) {
          return ResponsiveBody(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              child: SegmentedButton<bool>(
                segments: [
                  ButtonSegment(value: true, label: Text(l10n.upcomingLabel)),
                  ButtonSegment(value: false, label: Text(l10n.previousLabel)),
                ],
                selected: {_showUpcoming},
                onSelectionChanged: (v) =>
                    setState(() => _showUpcoming = v.first),
              ),
            ),
          );
        }
        if (items.isEmpty) {
          return SizedBox(
            height: 340,
            child: EmptyState(
              icon: Icons.event_busy,
              message: l10n.noAppointments,
              actionLabel: l10n.bookButton,
              onAction: () {
                p.start();
                context.push('/booking');
              },
            ),
          );
        }
        final booking = items[i - 2];
        return ResponsiveBody(
          child: Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: AppointmentCard(
              booking: booking,
              onTap: () => context.push('/appointments/${booking.reference}'),
            ),
          ),
        );
      },
    );
  }
}
