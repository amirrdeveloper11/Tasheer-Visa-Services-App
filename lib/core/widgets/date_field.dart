import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import '../utils/field_messages.dart';

/// Tap-to-pick date field with form validation.
class DateField extends StatelessWidget {
  const DateField({
    super.key,
    required this.label,
    required this.initialValue,
    required this.onChanged,
    required this.validator,
    required this.firstDate,
    required this.lastDate,
  });

  final String label;
  final DateTime? initialValue;
  final ValueChanged<DateTime> onChanged;
  final String? Function(DateTime? value) validator;
  final DateTime firstDate;
  final DateTime lastDate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: FormField<DateTime>(
        initialValue: initialValue,
        validator: validator,
        builder: (state) => InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSmall + 4),
          onTap: () async {
            final seed = state.value ?? DateTime.now();
            final initial = seed.isAfter(lastDate)
                ? lastDate
                : (seed.isBefore(firstDate) ? firstDate : seed);
            final picked = await showDatePicker(
              context: context,
              initialDate: initial,
              firstDate: firstDate,
              lastDate: lastDate,
            );
            if (picked != null) {
              state.didChange(picked);
              onChanged(picked);
            }
          },
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: label,
              errorText: state.errorText,
              suffixIcon: const Icon(Icons.calendar_today_outlined),
            ),
            child: Text(
              state.value == null ? '' : formatDate(context, state.value!),
            ),
          ),
        ),
      ),
    );
  }
}
