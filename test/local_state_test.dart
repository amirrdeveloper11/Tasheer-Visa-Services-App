import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasheer/core/services/demo_data_reset_service.dart';
import 'package:tasheer/features/application_tracking/data/tracking_local_data_source.dart';
import 'package:tasheer/features/application_tracking/presentation/tracking_provider.dart';
import 'package:tasheer/features/appointments/data/bookings_local_repository.dart';
import 'package:tasheer/features/appointments/domain/booking_event.dart';
import 'package:tasheer/features/fees/presentation/fees_provider.dart';
import 'package:tasheer/features/notifications/presentation/notifications_provider.dart';
import 'package:tasheer/features/passport_collection/domain/passport_record.dart';
import 'package:tasheer/features/passport_collection/presentation/passport_provider.dart';
import 'package:tasheer/features/profile/presentation/profile_provider.dart';
import 'package:tasheer/features/visa_inquiry/domain/inquiry.dart';
import 'package:tasheer/features/visa_inquiry/presentation/inquiry_provider.dart';

import 'support/fixtures.dart';

void main() {
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
  });

  test('bookings survive a JSON round trip through SharedPreferences',
      () async {
    final repo = BookingsLocalRepository(prefs);
    final provider = newBookingProvider(FakeBookingsRepository());
    fillWizardToReview(provider);
    final booking = await provider.confirm();
    await repo.saveAll([booking]);
    final loaded = BookingsLocalRepository(prefs).loadAll().single;
    expect(loaded.reference, booking.reference);
    expect(loaded.applicants.single.fullName, 'Test Person');
    expect(loaded.date, booking.date);
    expect(await repo.nextSequence(), 1);
    expect(await repo.nextSequence(), 2);
  });

  test('notifications: unread, mark read, mark all, booking events persist',
      () async {
    final n = NotificationsProvider(prefs, clock: () => fixedNow);
    final seeded = n.unreadCount;
    expect(seeded, greaterThan(0));
    await n.markRead(n.items.first.id);
    expect(n.unreadCount, seeded - 1);
    await n.onBookingEvent(
        const BookingEvent(BookingEventType.confirmed, 'TSH-DEMO-2026-000001'));
    expect(n.items.first.body.en, contains('TSH-DEMO-2026-000001'));
    await n.markAllRead();
    expect(n.unreadCount, 0);
    final reloaded = NotificationsProvider(prefs);
    expect(reloaded.unreadCount, 0);
    expect(reloaded.items.length, n.items.length);
  });

  test('tracking search is case/space tolerant and handles unknown refs', () {
    final t = TrackingProvider(const TrackingLocalDataSource());
    t.search('  demo-app-1003 ');
    expect(t.result?.reference, 'DEMO-APP-1003');
    t.search('NOPE');
    expect(t.result, isNull);
    expect(t.searched, isTrue);
  });

  test('passport collection persists', () async {
    final p = PassportProvider(prefs);
    final ready =
        p.records.firstWhere((r) => r.baseStatus == CollectionStatus.ready);
    expect(p.statusOf(ready), CollectionStatus.ready);
    await p.markCollected(ready.applicationReference);
    expect(PassportProvider(prefs).statusOf(ready), CollectionStatus.collected);
  });

  test('inquiries are stored locally with sequential references', () async {
    final p = InquiryProvider(prefs, clock: () => fixedNow);
    final a = await p.submit(
        category: InquiryCategory.general,
        name: 'A',
        email: 'a@b.co',
        message: 'Hello there, please help');
    final b = await p.submit(
        category: InquiryCategory.booking,
        name: 'B',
        email: 'b@b.co',
        message: 'Another question here');
    expect(a.reference, 'INQ-DEMO-2026-000001');
    expect(b.reference, 'INQ-DEMO-2026-000002');
    expect(InquiryProvider(prefs).inquiries, hasLength(2));
  });

  test('simulated payment and profile edits persist', () async {
    final fees = FeesProvider(prefs);
    await fees.simulatePayment('TSH-DEMO-2026-000001');
    expect(FeesProvider(prefs).isPaid('TSH-DEMO-2026-000001'), isTrue);

    final profile = ProfileProvider(prefs);
    expect(profile.profile.name, 'Demo User');
    await profile.update(const UserProfile(
        name: 'New Name', email: 'n@e.co', phone: '+1234567'));
    expect(ProfileProvider(prefs).profile.name, 'New Name');
  });

  test('reset service wipes prefs and runs every resetter', () async {
    await prefs.setString('x', 'y');
    var calls = 0;
    final service = DemoDataResetService(prefs, [
      () async => calls++,
      () async => calls++,
    ]);
    await service.resetAll();
    expect(prefs.getKeys(), isEmpty);
    expect(calls, 2);
  });
}
