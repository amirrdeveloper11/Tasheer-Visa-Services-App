# Security and privacy review (offline demo)

Scope: client-side review of the source in this archive.

| Check | Result |
|---|---|
| Network code (`http`, `HttpClient`, `dart:io` sockets, `Uri` fetches) | None in `lib/`. Source URLs are plain text, never requested. |
| Secrets / API keys / credentials | None. |
| Logging | No `print`/`debugPrint`; nothing sensitive is logged. |
| Permissions | Release manifest declares none. `INTERNET` appears only in the debug/profile manifests (Flutter tooling). |
| Real payment / auth claims | None. Payment is a labelled simulation; no card data is collected; "log out" only resets demo data. |
| Input handling | Every form field is validated (`FieldRules`), trimmed and length-limited (default 120, address 200, message 1000). Dates are range-checked. |
| Local storage | Plain `SharedPreferences` on-device only. Passport and contact values entered by the user are stored unencrypted, so the privacy dialog tells users to enter sample data only. "Clear demo data" wipes all keys. |
| QR / references | The QR encodes only the demo reference (`TSH-DEMO-YYYY-000001`); references are sequential and meaningless outside the app. |
| Dependencies | Five runtime packages (provider, go_router, shared_preferences, qr_flutter, intl). Vulnerability scanning was not possible offline; run `flutter pub outdated` before shipping. |

Before connecting a real backend: add secure storage for tokens, encrypt or stop
persisting passport data, add certificate pinning and server-side validation.
