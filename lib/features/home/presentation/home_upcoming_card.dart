import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../appointments/presentation/booking_provider.dart';
import '../../appointments/presentation/widgets/appointment_card.dart';

/// Next upcoming demo appointment, or a prompt to book one.
class HomeUpcomingCard extends StatelessWidget {
  const HomeUpcomingCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.watch<BookingProvider>();
    final next = p.upcoming.isEmpty ? null : p.upcoming.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.upcomingAppointment,
            style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        if (next != null)
          AppointmentCard(
            booking: next,
            onTap: () => context.push('/appointments/${next.reference}'),
          )
        else
          Card(
            child: ListTile(
              leading: const Icon(Icons.event_busy_outlined),
              title: Text(l10n.noAppointments),
              trailing: TextButton(
                onPressed: () {
                  p.start();
                  context.push('/booking');
                },
                child: Text(l10n.bookButton),
              ),
            ),
          ),
      ],
    );
  }
}
