import '../../../core/domain/localized_text.dart';
import '../../../core/domain/source_reference.dart';
import '../../../core/enums/source_type.dart';

abstract final class RequirementSources {
  static const mofaFamilyVisit = SourceReference(
    sourceName: 'MOFA e-service — Family Visit',
    sourceUrl: 'https://www.mofa.gov.sa/ar/eservices/Pages/svc13.aspx',
    sourceType: SourceType.mofaServiceRule,
    scope: SourceScope.mofaService,
    checkedAt: '2026-11-06',
    limitations: LocalizedText(
      'Sponsor/requester conditions for this MOFA service only.',
      'شروط الكفيل/مقدم الطلب لهذه الخدمة من وزارة الخارجية فقط.',
    ),
  );

  static const mofaPersonalVisit = SourceReference(
    sourceName: 'MOFA e-service — Personal Visit',
    sourceUrl: 'https://www.mofa.gov.sa/ar/eservices/Pages/svc93.aspx',
    sourceType: SourceType.mofaServiceRule,
    scope: SourceScope.mofaService,
    checkedAt: '2026-11-06',
    limitations: LocalizedText(
      'Applies only to the Personal Visit service, not other visa categories.',
      'تنطبق على خدمة الزيارة الشخصية فقط، وليس على فئات التأشيرات الأخرى.',
    ),
  );

  static const ksaTourism = SourceReference(
    sourceName: 'KSA Visa — Tourism details',
    sourceUrl: 'https://ksavisa.sa/visa/tourism/details',
    sourceType: SourceType.ksaVisaNationalPortal,
    scope: SourceScope.nationalPlatform,
    checkedAt: '2026-11-06',
    limitations: LocalizedText(
      'National portal page. Does not prove eligibility of Syrian nationals '
          'or availability at the Damascus center.',
      'صفحة البوابة الوطنية. لا تثبت أهلية حاملي الجنسية السورية ولا التوفر '
          'في مركز دمشق.',
    ),
  );

  static const ksaBusiness = SourceReference(
    sourceName: 'KSA Visa — Business Visit details',
    sourceUrl: 'https://ksavisa.sa/visa/business-visit/details',
    sourceType: SourceType.ksaVisaNationalPortal,
    scope: SourceScope.nationalPlatform,
    checkedAt: '2026-11-06',
    limitations: LocalizedText(
      'National portal statement; not a Damascus center processing guarantee.',
      'بيان من البوابة الوطنية، وليس ضماناً لمدة المعالجة في مركز دمشق.',
    ),
  );

  static const ksaOptions = SourceReference(
    sourceName: 'KSA Visa — Explore Visa Options',
    sourceUrl: 'https://ksavisa.sa/explore-visa-options',
    sourceType: SourceType.ksaVisaNationalPortal,
    scope: SourceScope.nationalPlatform,
    checkedAt: '2026-11-06',
    limitations: LocalizedText(
      'Category taxonomy only.',
      'تصنيف الفئات فقط.',
    ),
  );

  static const applicationForms = SourceReference(
    sourceName: 'MOFA / KSA Visa electronic application forms',
    sourceUrl: 'https://www.mofa.gov.sa/ar/eservices/Pages/svc13.aspx',
    sourceType: SourceType.mofaServiceRule,
    scope: SourceScope.mofaService,
    checkedAt: '2026-11-06',
    limitations: LocalizedText(
      'A field on a form shows data is collected, not that a document is '
          'mandatory for every visa type.',
      'ظهور حقل في نموذج يعني أن البيانات تُجمع، وليس أن المستند إلزامي لكل '
          'أنواع التأشيرات.',
    ),
  );
}
