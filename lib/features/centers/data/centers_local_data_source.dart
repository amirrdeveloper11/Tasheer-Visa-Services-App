import '../../../core/domain/localized_text.dart';
import '../../../core/domain/source_reference.dart';
import '../../../core/enums/source_type.dart';
import '../domain/visa_center.dart';

/// Only facts found in the 2026-11-06 research snapshot. Everything else
/// stays null ("Not publicly confirmed").
class CentersLocalDataSource {
  const CentersLocalDataSource();

  static const _tasheerNews = SourceReference(
    sourceName: 'Tasheer — announcement of the Damascus visa service center',
    sourceUrl: 'https://www.tasheer.com/ar/media-center/news/'
        'httpswwwtasheercomarmedia-centernews-4',
    sourceType: SourceType.tasheerCompanyPublication,
    scope: SourceScope.damascusCenter,
    checkedAt: '2026-11-06',
    limitations: LocalizedText(
      'News page dated 18 June 2026. Gives no address, hours or services.',
      'خبر بتاريخ 18 يونيو 2026، ولا يتضمن عنواناً أو ساعات عمل أو خدمات.',
    ),
  );

  static const _sana = SourceReference(
    sourceName: 'SANA — Tasheer center in Mazzeh, Damascus',
    sourceUrl: 'https://sana.sy/en/syria/2338093/',
    sourceType: SourceType.secondaryOfficialReport,
    scope: SourceScope.damascusCenter,
    checkedAt: '2026-11-06',
    limitations: LocalizedText(
      'Report dated 23 August 2026. District-level location only; does not '
          'list visa types or services.',
      'تقرير بتاريخ 23 أغسطس 2026. موقع على مستوى الحي فقط، ولا يذكر أنواع '
          'التأشيرات أو الخدمات.',
    ),
  );

  static const _contact = SourceReference(
    sourceName: 'Tasheer — contact page',
    sourceUrl: 'https://www.tasheer.com/ar/contact-us',
    sourceType: SourceType.tasheerCompanyPublication,
    scope: SourceScope.companyWide,
    checkedAt: '2026-11-06',
    limitations: LocalizedText(
      'Corporate contact details; not identified as the Damascus center.',
      'بيانات التواصل المؤسسية، ولم تُحدَّد على أنها خاصة بمركز دمشق.',
    ),
  );

  List<VisaCenter> centers() => const [
        VisaCenter(
          id: 'tasheer_damascus_demo',
          name: LocalizedText(
              'Tasheer Damascus — Demo Center', 'تأشير دمشق — مركز تجريبي'),
          reportedName: LocalizedText(
            'Tasheer Damascus Visa Service Center',
            'مركز تأشير لخدمات التأشيرات – دمشق',
          ),
          country: LocalizedText('Syria', 'سوريا'),
          city: LocalizedText('Damascus', 'دمشق'),
          district: LocalizedText('Mazzeh', 'المزة'),
          generalContactEmail: 'Info@tasheer.com',
          sources: [_tasheerNews, _sana, _contact],
        ),
      ];
}
