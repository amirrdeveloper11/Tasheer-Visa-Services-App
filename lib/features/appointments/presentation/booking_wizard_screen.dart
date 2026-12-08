import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import 'booking_provider.dart';
import 'steps/applicant_step.dart';
import 'widgets/booking_step_indicator.dart';
import 'steps/calendar_step.dart';
import 'steps/category_step.dart';
import 'steps/center_step.dart';
import 'steps/confirmation_step.dart';
import 'steps/extras_step.dart';
import 'steps/family_step.dart';
import 'steps/passport_step.dart';
import 'steps/review_step.dart';
import 'steps/service_step.dart';
import 'steps/sponsor_step.dart';

class BookingWizardScreen extends StatefulWidget {
  const BookingWizardScreen({super.key});

  @override
  State<BookingWizardScreen> createState() => _BookingWizardScreenState();
}

class _BookingWizardScreenState extends State<BookingWizardScreen> {
  static const _formSteps = {2, 3, 4};
  final List<GlobalKey<FormState>> _keys =
      List.generate(BookingProvider.stepCount, (_) => GlobalKey<FormState>());

  List<String> _titles(BuildContext context) {
    final l = context.l10n;
    return [
      l.stepService,
      l.stepCenter,
      l.stepSponsor,
      l.stepApplicant,
      l.stepPassport,
      l.stepFamily,
      l.stepCalendar,
      l.stepCategory,
      l.stepExtras,
      l.stepReview,
      l.stepConfirmation,
    ];
  }

  Widget _stepBody(int step) => switch (step) {
        0 => const ServiceStep(),
        1 => const CenterStep(),
        2 => SponsorStep(formKey: _keys[2]),
        3 => ApplicantStep(formKey: _keys[3]),
        4 => PassportStep(formKey: _keys[4]),
        5 => const FamilyStep(),
        6 => const CalendarStep(),
        7 => const CategoryStep(),
        8 => const ExtrasStep(),
        9 => const ReviewStep(),
        _ => const ConfirmationStep(),
      };

  Future<void> _onContinue(BookingProvider p) async {
    final step = p.step;
    if (_formSteps.contains(step) &&
        !(_keys[step].currentState?.validate() ?? false)) {
      return;
    }
    if (step != BookingProvider.reviewStep) {
      p.next();
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    final message = context.l10n.slotUnavailableError;
    try {
      await p.confirm();
    } on SlotUnavailableException {
      messenger.showSnackBar(SnackBar(content: Text(message)));
      p.goTo(6);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.watch<BookingProvider>();
    final step = p.step;
    final isConfirmation = step == BookingProvider.confirmationStep;
    return PopScope(
      canPop: step == 0 || isConfirmation,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) p.back();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.bookingTitle),
          leading: IconButton(
            icon: const Icon(Icons.close),
            tooltip: l10n.cancel,
            onPressed: () => context.go('/home'),
          ),
        ),
        body: SafeArea(
          child: ResponsiveBody(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.sm),
                  child: BookingStepIndicator(
                    step: step,
                    total: BookingProvider.stepCount,
                    title: _titles(context)[step],
                  ),
                ),
                Expanded(
                  child:
                      KeyedSubtree(key: ValueKey(step), child: _stepBody(step)),
                ),
                _BottomBar(
                  step: step,
                  canContinue: _formSteps.contains(step) || p.canContinue,
                  onBack: p.back,
                  onContinue: () => _onContinue(p),
                  onDone: () => context.go('/home'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.step,
    required this.canContinue,
    required this.onBack,
    required this.onContinue,
    required this.onDone,
  });

  final int step;
  final bool canContinue;
  final VoidCallback onBack;
  final VoidCallback onContinue;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (step == BookingProvider.confirmationStep) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: FilledButton(onPressed: onDone, child: Text(l10n.done)),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Row(
        children: [
          if (step > 0) ...[
            Expanded(
              child: OutlinedButton(onPressed: onBack, child: Text(l10n.back)),
            ),
            const SizedBox(width: AppSpacing.md),
          ],
          Expanded(
            flex: 2,
            child: FilledButton(
              onPressed: canContinue ? onContinue : null,
              child: Text(step == BookingProvider.reviewStep
                  ? l10n.confirmBooking
                  : l10n.continueLabel),
            ),
          ),
        ],
      ),
    );
  }
}
