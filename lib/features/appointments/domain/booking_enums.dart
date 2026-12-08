enum Gender { male, female }

enum MaritalStatus { single, married, divorced, widowed }

enum PassportType { ordinary, diplomatic, special, other }

enum AppointmentCategory { normal, vip }

/// Prototype statuses — not official Tasheer or government codes.
enum BookingStatus {
  pending,
  confirmed,
  cancelled,
  rescheduled,
  completed;

  bool get holdsSlot =>
      this == pending || this == confirmed || this == rescheduled;
}
