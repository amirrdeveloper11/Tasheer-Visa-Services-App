import 'applicant.dart';
import 'booking.dart';
import 'booking_draft.dart';
import 'booking_enums.dart';
import 'sponsor_info.dart';

/// Read-only view shared by the review step, confirmation and appointment
/// details, so the summary UI exists once.
class BookingSnapshot {
  const BookingSnapshot({
    required this.serviceOptionId,
    required this.centerId,
    required this.sponsor,
    required this.applicants,
    required this.date,
    required this.slot,
    required this.category,
    required this.additionalServiceIds,
  });

  final String serviceOptionId;
  final String centerId;
  final SponsorInfo sponsor;
  final List<Applicant> applicants;
  final DateTime date;
  final String slot;
  final AppointmentCategory category;
  final List<String> additionalServiceIds;

  factory BookingSnapshot.fromBooking(Booking b) => BookingSnapshot(
        serviceOptionId: b.serviceOptionId,
        centerId: b.centerId,
        sponsor: b.sponsor,
        applicants: b.applicants,
        date: b.date,
        slot: b.slot,
        category: b.category,
        additionalServiceIds: b.additionalServiceIds,
      );

  factory BookingSnapshot.fromDraft(BookingDraft d) => BookingSnapshot(
        serviceOptionId: d.serviceOptionId!,
        centerId: d.centerId!,
        sponsor: d.sponsor,
        applicants: [d.primary, ...d.family],
        date: d.date!,
        slot: d.slot!,
        category: d.category,
        additionalServiceIds: d.additionalServiceIds.toList(),
      );
}
