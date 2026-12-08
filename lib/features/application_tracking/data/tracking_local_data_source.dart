import '../../../core/domain/localized_text.dart';
import '../domain/tracking_record.dart';
import '../domain/tracking_repository.dart';

/// Simulated tracking records. Not connected to any Tasheer system.
class TrackingLocalDataSource implements TrackingRepository {
  const TrackingLocalDataSource();

  static const _submitted =
      LocalizedText('Application submitted (demo)', 'تم تقديم الطلب (تجريبي)');
  static const _review =
      LocalizedText('Under review (demo)', 'قيد المراجعة (تجريبي)');

  @override
  List<TrackingRecord> getRecords() => [
        TrackingRecord(
          reference: 'DEMO-APP-1001',
          service: const LocalizedText('Tourism', 'سياحة'),
          status: TrackingStatus.underReview,
          submittedAt: DateTime(2026, 10, 28),
          lastUpdate: DateTime(2026, 10, 30),
          instructions: const LocalizedText(
              'No action needed. Check again later (demo).',
              'لا حاجة لأي إجراء. تحقق لاحقاً (تجريبي).'),
          timeline: [
            TrackingEvent(
                TrackingStatus.submitted, DateTime(2026, 10, 28), _submitted),
            TrackingEvent(
                TrackingStatus.underReview, DateTime(2026, 10, 30), _review),
          ],
        ),
        TrackingRecord(
          reference: 'DEMO-APP-1002',
          service: const LocalizedText('Business', 'أعمال'),
          status: TrackingStatus.infoRequired,
          submittedAt: DateTime(2026, 10, 20),
          lastUpdate: DateTime(2026, 11, 3),
          instructions: const LocalizedText(
              'Additional information is requested (demo).',
              'مطلوب معلومات إضافية (تجريبي).'),
          timeline: [
            TrackingEvent(
                TrackingStatus.submitted, DateTime(2026, 10, 20), _submitted),
            TrackingEvent(
                TrackingStatus.underReview, DateTime(2026, 10, 24), _review),
            TrackingEvent(
                TrackingStatus.infoRequired,
                DateTime(2026, 11, 3),
                const LocalizedText('Additional information required (demo)',
                    'مطلوب معلومات إضافية (تجريبي)')),
          ],
        ),
        TrackingRecord(
          reference: 'DEMO-APP-1003',
          service: const LocalizedText('Umrah', 'عمرة'),
          status: TrackingStatus.readyForCollection,
          submittedAt: DateTime(2026, 10, 10),
          lastUpdate: DateTime(2026, 11, 5),
          instructions: const LocalizedText(
              'Your demo passport is ready. See Passport collection.',
              'جوازك التجريبي جاهز. راجع استلام الجواز.'),
          timeline: [
            TrackingEvent(
                TrackingStatus.submitted, DateTime(2026, 10, 10), _submitted),
            TrackingEvent(
                TrackingStatus.underReview, DateTime(2026, 10, 14), _review),
            TrackingEvent(
                TrackingStatus.approved,
                DateTime(2026, 11, 2),
                const LocalizedText(
                    'Approved (demo)', 'تمت الموافقة (تجريبي)')),
            TrackingEvent(
                TrackingStatus.readyForCollection,
                DateTime(2026, 11, 5),
                const LocalizedText(
                    'Ready for collection (demo)', 'جاهز للاستلام (تجريبي)')),
          ],
        ),
        TrackingRecord(
          reference: 'DEMO-APP-1004',
          service:
              const LocalizedText('Family and Friends', 'العائلة والأصدقاء'),
          status: TrackingStatus.submitted,
          submittedAt: DateTime(2026, 11, 6),
          lastUpdate: DateTime(2026, 11, 6),
          instructions: const LocalizedText(
              'Submitted. Waiting for review (demo).',
              'تم التقديم. بانتظار المراجعة (تجريبي).'),
          timeline: [
            TrackingEvent(
                TrackingStatus.submitted, DateTime(2026, 11, 6), _submitted)
          ],
        ),
      ];
}
