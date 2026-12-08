import '../../../core/domain/localized_text.dart';
import '../domain/app_notification.dart';

/// Demo notifications shipped with the prototype (all simulated).
List<AppNotification> seedNotifications() => [
      AppNotification(
        id: 'seed_welcome',
        type: NotificationType.info,
        title: const LocalizedText('Welcome to the TASHEER demo',
            'مرحباً بك في النسخة التجريبية من تأشير'),
        body: const LocalizedText(
          'This prototype is not connected to Tasheer systems. All data is local demo data.',
          'هذا النموذج غير متصل بأنظمة تأشير. جميع البيانات محلية وتجريبية.',
        ),
        createdAt: DateTime(2026, 11, 1, 9),
      ),
      AppNotification(
        id: 'seed_tracking',
        type: NotificationType.tracking,
        title: const LocalizedText(
            'Demo application update', 'تحديث تجريبي للطلب'),
        body: const LocalizedText(
          'Demo application DEMO-APP-1002 needs additional information (simulated).',
          'الطلب التجريبي DEMO-APP-1002 يحتاج إلى معلومات إضافية (محاكاة).',
        ),
        createdAt: DateTime(2026, 11, 3, 14),
      ),
      AppNotification(
        id: 'seed_passport',
        type: NotificationType.passport,
        title: const LocalizedText(
            'Demo passport ready', 'جواز تجريبي جاهز للاستلام'),
        body: const LocalizedText(
          'Demo application DEMO-APP-1003 is marked ready for collection (simulated).',
          'الطلب التجريبي DEMO-APP-1003 جاهز للاستلام (محاكاة).',
        ),
        createdAt: DateTime(2026, 11, 5, 11),
      ),
    ];
