# Feature implementation status

"Implemented" = source written; the Dart analyzer reports no issues against
Flutter 3.35.4 sources. **Nothing has been run on a device or with the real Flutter test runner.**

| Feature | Status | Notes |
|---|---|---|
| Splash, onboarding (persisted) | Implemented | |
| Home dashboard | Implemented | curved hero, search, promo carousel, category rail, quick services, upcoming, center |
| Visa catalogue + details | Implemented | 23 options; availability/processing/fee shown as "Not publicly confirmed" |
| Requirements + checklist | Implemented | 6 evidence-labelled sets; progress persisted |
| Centers | Implemented | Single sourced Damascus demo center |
| Booking wizard (11 steps) | Implemented | validation, family members, simulated slots, review, QR |
| Appointments | Implemented | upcoming/previous, detail, reschedule, cancel, history |
| Application tracking | Implemented | 4 simulated records |
| Visa inquiry | Implemented | stored locally, simulated confirmation |
| Passport collection | Implemented | 3 simulated records, persisted "collected" |
| Fees | Implemented | demo units, simulated payment |
| Notifications | Implemented | seed + booking events, read/unread persisted |
| Profile | Implemented | editable sample profile, shortcuts |
| Settings | Implemented | language, theme, about, privacy, clear data |
| Arabic/English + RTL | Implemented | ARB parity tested |
| Tablet/desktop layout | Implemented | NavigationRail, width-capped content |

## Known gaps

* No `pubspec.lock`, Gradle wrapper jar or iOS folder (create the project with `flutter create`).
* Booking steps differ slightly from the second master prompt's list; they
  follow the detailed Section 7F flow (service, center, sponsor, applicant,
  passport, family, calendar, category, extras, review, confirmation).
* `requirements_local_data_source.dart` (~325 lines) is data-only.
* No widget/integration tests; unit tests cover rules and providers.
* Accessibility and golden/visual testing not performed.
