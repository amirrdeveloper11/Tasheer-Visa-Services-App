import '../../../core/domain/localized_text.dart';
import '../domain/passport_record.dart';

const _center = 'tasheer_damascus_demo';

/// Demo passport-collection records (simulated).
List<PassportRecord> seedPassportRecords() => [
      PassportRecord(
        applicationReference: 'DEMO-APP-1003',
        baseStatus: CollectionStatus.ready,
        centerId: _center,
        collectionDate: DateTime(2026, 11, 12),
        instructions: const LocalizedText(
          'Demo instructions: bring a valid ID and your application reference.',
          'تعليمات تجريبية: أحضر هوية سارية ورقم مرجع الطلب.',
        ),
      ),
      const PassportRecord(
        applicationReference: 'DEMO-APP-1001',
        baseStatus: CollectionStatus.notReady,
        centerId: _center,
        instructions: LocalizedText(
          'Demo: not ready yet. You will be notified when it is ready.',
          'تجريبي: غير جاهز بعد. سيتم إشعارك عند الجاهزية.',
        ),
      ),
      const PassportRecord(
        applicationReference: 'DEMO-APP-1004',
        baseStatus: CollectionStatus.notReady,
        centerId: _center,
        instructions: LocalizedText(
          'Demo: application only just submitted.',
          'تجريبي: تم تقديم الطلب للتو.',
        ),
      ),
    ];
