enum BookingEventType { confirmed, cancelled, rescheduled }

class BookingEvent {
  const BookingEvent(this.type, this.reference);

  final BookingEventType type;
  final String reference;
}
