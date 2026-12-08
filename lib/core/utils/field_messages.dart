import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../localization/l10n_extension.dart';
import 'field_rules.dart';

String? fieldMessage(AppLocalizations l10n, FieldIssue? issue) =>
    switch (issue) {
      null => null,
      FieldIssue.required => l10n.errRequired,
      FieldIssue.invalidPhone => l10n.errPhone,
      FieldIssue.invalidEmail => l10n.errEmail,
      FieldIssue.invalidPassportNumber => l10n.errPassportNumber,
      FieldIssue.invalidId => l10n.errId,
      FieldIssue.futureDate => l10n.errFutureDate,
      FieldIssue.dateRequired => l10n.errDateRequired,
      FieldIssue.expiryBeforeIssue => l10n.errExpiryBeforeIssue,
      FieldIssue.passportExpired => l10n.errPassportExpired,
      FieldIssue.tooShort => l10n.errTooShort,
    };

String formatDate(BuildContext context, DateTime date) =>
    DateFormat.yMMMd(Localizations.localeOf(context).toString()).format(date);

String formatDay(BuildContext context, DateTime date) =>
    DateFormat.d(Localizations.localeOf(context).toString()).format(date);

String formatMonth(BuildContext context, DateTime date) =>
    DateFormat.MMM(Localizations.localeOf(context).toString()).format(date);
