import '../../../core/domain/localized_text.dart';

enum NotificationType { booking, tracking, passport, info }

class AppNotification {
  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.createdAt,
  });

  final String id;
  final NotificationType type;
  final LocalizedText title;
  final LocalizedText body;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'titleEn': title.en,
        'titleAr': title.ar,
        'bodyEn': body.en,
        'bodyAr': body.ar,
        'createdAt': createdAt.toIso8601String(),
      };

  factory AppNotification.fromJson(Map<String, dynamic> j) => AppNotification(
        id: j['id'] as String,
        type: NotificationType.values.byName(j['type'] as String),
        title: LocalizedText(j['titleEn'] as String, j['titleAr'] as String),
        body: LocalizedText(j['bodyEn'] as String, j['bodyAr'] as String),
        createdAt: DateTime.parse(j['createdAt'] as String),
      );
}
