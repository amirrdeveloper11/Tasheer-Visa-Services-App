import '../../../core/domain/localized_text.dart';
import '../../../core/domain/source_reference.dart';
import '../../../core/enums/source_type.dart';
import '../domain/visa_category.dart';

/// Static copy of the KSA Visa portal taxonomy (checked 2026-11-06).
/// Arabic names should be re-verified against the portal's Arabic pages.
class VisaCatalogueLocalDataSource {
  const VisaCatalogueLocalDataSource();

  static const SourceReference _source = SourceReference(
    sourceName: 'KSA Visa — Explore Visa Options',
    sourceUrl: 'https://ksavisa.sa/explore-visa-options',
    sourceType: SourceType.ksaVisaNationalPortal,
    scope: SourceScope.nationalPlatform,
    checkedAt: '2026-11-06',
    limitations: LocalizedText(
      'National-level taxonomy only. Not proof of availability at the '
          'Damascus center.',
      'تصنيف على المستوى الوطني فقط، وليس دليلاً على التوفر في مركز دمشق.',
    ),
  );

  static const SourceReference _mofaSource = SourceReference(
    sourceName: 'MOFA e-service — Personal Visit',
    sourceUrl: 'https://www.mofa.gov.sa/ar/eservices/Pages/svc93.aspx',
    sourceType: SourceType.mofaServiceRule,
    scope: SourceScope.mofaService,
    checkedAt: '2026-11-06',
    limitations: LocalizedText(
      'A separate MOFA service for a Saudi requester, not the same as KSA '
          'Visa\'s Family and Friends category. Availability at Damascus unknown.',
      'خدمة مستقلة من وزارة الخارجية لمقدم طلب سعودي، وليست نفس فئة العائلة '
          'والأصدقاء في منصة التأشيرات. التوفر في دمشق غير معروف.',
    ),
  );

  List<VisaCategoryGroup> groups() => const [
        VisaCategoryGroup(
          id: 'visit',
          nameEn: 'Visit',
          nameAr: 'زيارة',
          source: _source,
          options: [
            VisaOption(id: 'tourism', nameEn: 'Tourism', nameAr: 'سياحة'),
            VisaOption(
                id: 'family_friends',
                nameEn: 'Family and Friends',
                nameAr: 'العائلة والأصدقاء'),
            VisaOption(id: 'medical', nameEn: 'Medical', nameAr: 'علاج'),
            VisaOption(id: 'umrah', nameEn: 'Umrah', nameAr: 'عمرة'),
            VisaOption(id: 'business', nameEn: 'Business', nameAr: 'أعمال'),
          ],
        ),
        VisaCategoryGroup(
          id: 'transit',
          nameEn: 'Transit',
          nameAr: 'عبور',
          source: _source,
          options: [
            VisaOption(
                id: 'land_transit',
                nameEn: 'Land Transit Visa',
                nameAr: 'تأشيرة عبور بري'),
            VisaOption(
                id: 'air_transit',
                nameEn: 'Air Transit Visa',
                nameAr: 'تأشيرة عبور جوي'),
            VisaOption(
                id: 'sea_transit',
                nameEn: 'Sea Transit Visa',
                nameAr: 'تأشيرة عبور بحري'),
          ],
        ),
        VisaCategoryGroup(
          id: 'work',
          nameEn: 'Work',
          nameAr: 'عمل',
          source: _source,
          options: [
            VisaOption(
                id: 'seasonal_work',
                nameEn: 'Seasonal Work Visa',
                nameAr: 'تأشيرة عمل موسمي'),
            VisaOption(
                id: 'permanent_work',
                nameEn: 'Permanent Work Visa',
                nameAr: 'تأشيرة عمل دائم'),
            VisaOption(
                id: 'temporary_work',
                nameEn: 'Temporary Work Visa',
                nameAr: 'تأشيرة عمل مؤقت'),
          ],
        ),
        VisaCategoryGroup(
          id: 'hajj',
          nameEn: 'Hajj',
          nameAr: 'حج',
          source: _source,
          options: [
            VisaOption(
                id: 'hajj',
                nameEn: 'Hajj Visa (seasonal)',
                nameAr: 'تأشيرة الحج (موسمية)'),
          ],
        ),
        VisaCategoryGroup(
          id: 'other',
          nameEn: 'Other',
          nameAr: 'أخرى',
          source: _source,
          options: [
            VisaOption(
                id: 'eta',
                nameEn: 'Electronic Travel Authorization (ETA)',
                nameAr: 'التصريح الإلكتروني للسفر'),
            VisaOption(id: 'residency', nameEn: 'Residency', nameAr: 'إقامة'),
            VisaOption(id: 'escort', nameEn: 'Escort', nameAr: 'مرافق'),
            VisaOption(
                id: 'diplomatic',
                nameEn: 'Diplomatic Visa',
                nameAr: 'تأشيرة دبلوماسية'),
            VisaOption(
                id: 'special', nameEn: 'Special Visa', nameAr: 'تأشيرة خاصة'),
            VisaOption(
                id: 'missions_orgs',
                nameEn: 'Missions and Organisations Visit',
                nameAr: 'زيارة البعثات والمنظمات'),
            VisaOption(
                id: 'education',
                nameEn: 'Education Visa',
                nameAr: 'تأشيرة دراسية'),
            VisaOption(
                id: 'goods',
                nameEn: 'Transport of Goods',
                nameAr: 'نقل البضائع'),
            VisaOption(
                id: 'reentry_extension',
                nameEn: 'Re-entry Visa Extension',
                nameAr: 'تمديد تأشيرة العودة'),
            VisaOption(
                id: 'ratify',
                nameEn: 'Ratify Applications',
                nameAr: 'تصديق الطلبات'),
          ],
        ),
        VisaCategoryGroup(
          id: 'mofa',
          nameEn: 'MOFA e-services',
          nameAr: 'الخدمات الإلكترونية لوزارة الخارجية',
          source: _mofaSource,
          options: [
            VisaOption(
                id: 'personal_visit',
                nameEn: 'Personal Visit (MOFA service)',
                nameAr: 'الزيارة الشخصية (خدمة وزارة الخارجية)'),
          ],
        ),
      ];
}
