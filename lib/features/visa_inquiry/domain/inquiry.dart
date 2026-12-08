enum InquiryCategory { general, requirements, booking, tracking, other }

/// A locally stored demo inquiry. Never transmitted.
class Inquiry {
  const Inquiry({
    required this.reference,
    required this.category,
    required this.name,
    required this.email,
    required this.message,
    required this.createdAt,
    this.applicationReference,
  });

  final String reference;
  final InquiryCategory category;
  final String name;
  final String email;
  final String message;
  final DateTime createdAt;
  final String? applicationReference;

  Map<String, dynamic> toJson() => {
        'reference': reference,
        'category': category.name,
        'name': name,
        'email': email,
        'message': message,
        'createdAt': createdAt.toIso8601String(),
        'applicationReference': applicationReference,
      };

  factory Inquiry.fromJson(Map<String, dynamic> j) => Inquiry(
        reference: j['reference'] as String,
        category: InquiryCategory.values.byName(j['category'] as String),
        name: j['name'] as String,
        email: j['email'] as String,
        message: j['message'] as String,
        createdAt: DateTime.parse(j['createdAt'] as String),
        applicationReference: j['applicationReference'] as String?,
      );
}
