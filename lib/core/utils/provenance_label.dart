import '../enums/source_type.dart';
import '../localization/l10n_extension.dart';

String provenanceLabel(AppLocalizations l10n, SourceType type) =>
    switch (type) {
      SourceType.tasheerCompanyPublication ||
      SourceType.damascusCenterConfirmed =>
        l10n.provenanceTasheer,
      SourceType.ksaVisaNationalPortal => l10n.provenanceKsaVisa,
      SourceType.mofaServiceRule => l10n.provenanceMofa,
      SourceType.secondaryOfficialReport => l10n.provenanceSana,
      SourceType.demoOnly => l10n.provenanceDemoOnly,
      SourceType.notPubliclyConfirmed => l10n.notPubliclyConfirmed,
    };

String scopeLabel(AppLocalizations l10n, SourceScope scope) => switch (scope) {
      SourceScope.companyWide => l10n.scopeCompanyWide,
      SourceScope.nationalPlatform => l10n.scopeNational,
      SourceScope.mofaService => l10n.scopeMofa,
      SourceScope.damascusCenter => l10n.scopeDamascus,
    };
