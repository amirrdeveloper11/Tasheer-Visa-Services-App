import 'applicant.dart';
import 'booking_enums.dart';
import 'sponsor_info.dart';

/// Mutable wizard state. Lives in BookingProvider so it survives
/// language/theme changes and back/forward navigation.
class BookingDraft {
  String? serviceOptionId;
  String? centerId;
  SponsorInfo sponsor = const SponsorInfo();
  Applicant primary = const Applicant();
  List<Applicant> family = [];
  DateTime? date;
  String? slot;
  AppointmentCategory category = AppointmentCategory.normal;
  Set<String> additionalServiceIds = {};
  bool termsAccepted = false;

  int get applicantCount => 1 + family.length;
}
