import '../../../../core/localization/l10n_extension.dart';
import '../../domain/booking_enums.dart';

String genderLabel(AppLocalizations l, Gender v) =>
    v == Gender.male ? l.genderMale : l.genderFemale;

String maritalLabel(AppLocalizations l, MaritalStatus v) => switch (v) {
      MaritalStatus.single => l.maritalSingle,
      MaritalStatus.married => l.maritalMarried,
      MaritalStatus.divorced => l.maritalDivorced,
      MaritalStatus.widowed => l.maritalWidowed,
    };

String passportTypeLabel(AppLocalizations l, PassportType v) => switch (v) {
      PassportType.ordinary => l.passportOrdinary,
      PassportType.diplomatic => l.passportDiplomatic,
      PassportType.special => l.passportSpecial,
      PassportType.other => l.passportOther,
    };

String categoryLabel(AppLocalizations l, AppointmentCategory v) =>
    v == AppointmentCategory.normal ? l.categoryNormal : l.categoryVip;
