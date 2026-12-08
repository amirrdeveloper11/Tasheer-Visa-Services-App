# Demo data

| Data | Location | Nature |
|---|---|---|
| Visa catalogue (23 options) | `visa_services/data/visa_catalogue_local_data_source.dart` | Taxonomy from KSA Visa / MOFA (sourced) |
| Requirement sets | `visa_requirements/data/` | Sourced statements, evidence-labelled |
| Center | `centers/data/` | Sourced district only; rest unconfirmed |
| Additional services + demo fees | `additional_services/data/` | Names company-wide sourced; **fees are invented demo units** |
| Booking fees (100/applicant + 20) | `appointments/domain/fee_calculator.dart` | **Demo units**, not official |
| Time slots / capacity | `appointments/domain/demo_availability.dart` | Synthetic, deterministic, **not Tasheer's schedule** |
| Tracking records `DEMO-APP-1001..1004` | `application_tracking/data/` | Simulated |
| Passport collection records | `passport_collection/data/` | Simulated |
| Notifications seed | `notifications/data/notifications_seed.dart` | Simulated |
| Profile | `profile/presentation/profile_provider.dart` | Sample user only |

Persisted keys: `settings.*`, `onboarding.completed`, `requirements.prepared`,
`bookings.v1`, `bookings.counter`, `notifications.*`, `passport.collected`,
`inquiries.v1`, `inquiries.counter`, `fees.paid`, `profile.v1`.
