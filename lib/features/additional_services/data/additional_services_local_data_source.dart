import '../../../core/domain/localized_text.dart';
import '../../../core/domain/source_reference.dart';
import '../../../core/enums/source_type.dart';
import '../domain/additional_service.dart';
import '../domain/additional_services_repository.dart';

class AdditionalServicesLocalDataSource
    implements AdditionalServicesRepository {
  const AdditionalServicesLocalDataSource();

  static const _source = SourceReference(
    sourceName: 'Tasheer — Visa Solutions',
    sourceUrl: 'https://www.tasheer.com/ar/solutions/visa-solutions',
    sourceType: SourceType.tasheerCompanyPublication,
    scope: SourceScope.companyWide,
    checkedAt: '2026-11-06',
    limitations: LocalizedText(
      'Company-wide service list. Not confirmed for the Damascus center; no '
          'prices published.',
      'قائمة خدمات على مستوى الشركة. غير مؤكدة لمركز دمشق، ولا توجد أسعار منشورة.',
    ),
  );

  @override
  List<AdditionalService> getServices() => const [
        AdditionalService(
            id: 'sms',
            name: LocalizedText('SMS status notifications',
                'إشعارات الحالة عبر الرسائل النصية'),
            demoFee: 2,
            source: _source),
        AdditionalService(
            id: 'passport_delivery',
            name: LocalizedText('Passport delivery', 'توصيل الجواز'),
            demoFee: 15,
            source: _source),
        AdditionalService(
            id: 'photography',
            name: LocalizedText('Photography', 'التصوير الفوتوغرافي'),
            demoFee: 5,
            source: _source),
        AdditionalService(
            id: 'photocopying',
            name: LocalizedText('Photocopying', 'تصوير المستندات'),
            demoFee: 3,
            source: _source),
        AdditionalService(
            id: 'printing',
            name: LocalizedText('Document printing', 'طباعة المستندات'),
            demoFee: 3,
            source: _source),
        AdditionalService(
            id: 'vip_lounge',
            name: LocalizedText('VIP Lounge', 'صالة كبار الزوار'),
            demoFee: 25,
            source: _source),
      ];
}
