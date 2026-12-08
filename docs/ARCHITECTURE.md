# Architecture

Feature-first, with `domain` (models, rules, repository interfaces), `data`
(local data sources / repository implementations) and `presentation`
(providers, screens, widgets) inside each feature.

```
lib/
  main.dart                 prefs -> AppProviders -> TasheerApp
  app/                      composition root (app_providers), router, MaterialApp
  core/                     theme, responsive, l10n extension, shared widgets,
                            validation rules, provenance/source model, reset service
  features/
    splash, onboarding, home, settings, profile, notifications
    visa_services (catalogue + details), visa_requirements, centers
    additional_services, appointments (booking wizard + management)
    application_tracking, passport_collection, visa_inquiry, fees
  l10n/                     app_en.arb, app_ar.arb
```

## Key decisions

* **Provider only.** `AppProviders` builds each `ChangeNotifier` once (stateful
  root) so state survives language/theme changes. The booking provider emits
  `BookingEvent`s consumed by notifications (no feature-to-feature imports of
  UI code).
* **Pure rules.** `FieldRules`, `SponsorRules`, `DemoAvailability` and
  `FeeCalculator` are plain Dart and unit tested; UI maps `FieldIssue` to
  localized messages.
* **Wizard state** lives in `BookingProvider` (draft + step). Text input edits
  the draft without rebuilding; selections call `update` which notifies.
  Each form step has its own `GlobalKey<FormState>`.
* **Persistence:** `SharedPreferences` (JSON for bookings, notifications,
  inquiries, profile; string lists for checklist/payment/passport flags).
* **Reset:** `DemoDataResetService` clears prefs, then every provider's
  `resetToDefaults()`; the router returns to the splash screen.
* **Provenance:** `SourceReference` + `SourceTile` / `ProvenanceChip` keep every
  official claim attributable.
* **Navigation** is centralized in `app/app_router.dart` (GoRouter).

## Extending later (backend-ready, not implemented)

Every feature reads data through a repository interface
(`VisaCatalogueRepository`, `CentersRepository`, `RequirementsRepository`,
`AdditionalServicesRepository`, `BookingsRepository`, `TrackingRepository`).
Add an API-backed implementation and swap it in `app/app_providers.dart`;
providers and screens stay unchanged. No networking code exists today.

## Design system

`core/theme/app_theme.dart` (Material 3, brand blue, IBM Plex Sans Arabic),
`core/widgets/` (curved header, layered icon art, empty state, info rows, form
fields, source tiles), `core/constants/` (colors, spacing, shadows). Layout is
RTL-safe (directional insets/positions only).
