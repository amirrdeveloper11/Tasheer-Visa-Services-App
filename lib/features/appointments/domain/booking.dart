import 'applicant.dart';
import 'booking_enums.dart';
import 'sponsor_info.dart';

class StatusEntry {
  const StatusEntry(this.status, this.at);

  final BookingStatus status;
  final DateTime at;

  Map<String, dynamic> toJson() =>
      {'status': status.name, 'at': at.toIso8601String()};

  factory StatusEntry.fromJson(Map<String, dynamic> j) => StatusEntry(
        BookingStatus.values.byName(j['status'] as String),
        DateTime.parse(j['at'] as String),
      );
}

/// A locally saved DEMO booking. Never submitted anywhere.
class Booking {
  const Booking({
    required this.reference,
    required this.serviceOptionId,
    required this.centerId,
    required this.sponsor,
    required this.applicants,
    required this.date,
    required this.slot,
    required this.category,
    required this.additionalServiceIds,
    required this.demoTotal,
    required this.status,
    required this.history,
    required this.createdAt,
  });

  final String reference;
  final String serviceOptionId;
  final String centerId;
  final SponsorInfo sponsor;
  final List<Applicant> applicants;
  final DateTime date;
  final String slot;
  final AppointmentCategory category;
  final List<String> additionalServiceIds;
  final int demoTotal;
  final BookingStatus status;
  final List<StatusEntry> history;
  final DateTime createdAt;

  Booking copyWith({
    DateTime? date,
    String? slot,
    BookingStatus? status,
    List<StatusEntry>? history,
  }) =>
      Booking(
        reference: reference,
        serviceOptionId: serviceOptionId,
        centerId: centerId,
        sponsor: sponsor,
        applicants: applicants,
        date: date ?? this.date,
        slot: slot ?? this.slot,
        category: category,
        additionalServiceIds: additionalServiceIds,
        demoTotal: demoTotal,
        status: status ?? this.status,
        history: history ?? this.history,
        createdAt: createdAt,
      );

  Map<String, dynamic> toJson() => {
        'reference': reference,
        'serviceOptionId': serviceOptionId,
        'centerId': centerId,
        'sponsor': sponsor.toJson(),
        'applicants': applicants.map((a) => a.toJson()).toList(),
        'date': date.toIso8601String(),
        'slot': slot,
        'category': category.name,
        'additionalServiceIds': additionalServiceIds,
        'demoTotal': demoTotal,
        'status': status.name,
        'history': history.map((h) => h.toJson()).toList(),
        'createdAt': createdAt.toIso8601String(),
      };

  factory Booking.fromJson(Map<String, dynamic> j) => Booking(
        reference: j['reference'] as String,
        serviceOptionId: j['serviceOptionId'] as String,
        centerId: j['centerId'] as String,
        sponsor: SponsorInfo.fromJson(j['sponsor'] as Map<String, dynamic>),
        applicants: (j['applicants'] as List)
            .map((a) => Applicant.fromJson(a as Map<String, dynamic>))
            .toList(),
        date: DateTime.parse(j['date'] as String),
        slot: j['slot'] as String,
        category: AppointmentCategory.values.byName(j['category'] as String),
        additionalServiceIds:
            (j['additionalServiceIds'] as List).cast<String>(),
        demoTotal: j['demoTotal'] as int,
        status: BookingStatus.values.byName(j['status'] as String),
        history: (j['history'] as List)
            .map((h) => StatusEntry.fromJson(h as Map<String, dynamic>))
            .toList(),
        createdAt: DateTime.parse(j['createdAt'] as String),
      );
}
