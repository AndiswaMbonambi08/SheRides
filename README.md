# SheRides — frontend

Built to address a real safety gap in ride-sharing: verified, women-only rides with an accessible panic/SOS flow built in from the start, not bolted on as an afterthought.

A Flutter frontend for SheRides, a women's safety-focused ride app. This covers the full screen flow from splash to profile, settings and FAQ. It uses a warm blush and pink color palette throughout and is built as a starting point to connect to your ASP.NET Core backend.

## Screens included

- `splash_screen.dart` — pink splash screen with the SheRides name
- `onboarding_screen.dart` — sign up with SA ID (Luhn-validated) verification
- `home_screen.dart` — ride request, recent trips, activity tab, bottom nav
- `driver_match_screen.dart` — matched driver details, message/share trip
- `trip_screen.dart` — active trip, live sharing indicator, SOS access
- `panic_screen.dart` — hold-to-trigger SOS with emergency contacts
- `trip_complete_screen.dart` — arrival, rating, report link
- `report_screen.dart` — incident reporting form
- `profile_screen.dart` — account details, ID verified badge, section links
- `settings_screen.dart` — notifications, privacy, language, account controls
- `faq_screen.dart` — expandable FAQ with real safety-relevant answers
- `emergency_contacts_screen.dart` — manage who gets alerted on SOS

## Running it

1. Install Flutter: https://docs.flutter.dev/get-started/install
2. From this folder, run:
   ```
   flutter pub get
   flutter run
   ```
3. To build for testing distribution:
   - Android: `flutter build appbundle` (upload to Google Play closed testing)
   - iOS: `flutter build ipa` (upload via Xcode to TestFlight)

## Next steps to connect to your backend

All screens currently use placeholder/mock data (e.g. the driver "Thandi N.",
sample trip history). To make this functional:

1. Add an HTTP client package (e.g. `http` or `dio`) to `pubspec.yaml`
2. Create a `services/` folder with an API client pointing at your
   ASP.NET Core backend endpoints (auth, ride request, driver matching)
3. Replace the hardcoded values in each screen with data fetched from
   those services, and wire up state management (e.g. `provider` or
   `riverpod`) once the screens are talking to real data
4. Wire the SOS trigger in `panic_screen.dart` to your backend's alert
   endpoint, and to real SMS/push notification delivery
5. Add real location services (`geolocator` package) to replace the
   map placeholders

## Design notes

Colors are defined centrally in `theme/app_theme.dart` so the palette
stays consistent and easy to adjust. The splash, onboarding, driver
match, and trip screens use the blush/coral backgrounds; the home,
profile, settings, and FAQ screens use a white background with pink
accents, matching how the original mockups were designed.

## Screenshots
<img width="602" height="940" alt="Screenshot 2026-08-08 073429" src="https://github.com/user-attachments/assets/922fa179-f21e-4e9e-820b-339dbd4be8a2" />
<img width="602" height="940" alt="Screenshot 2026-08-08 073504" src="https://github.com/user-attachments/assets/1c700224-3070-4bdd-bc06-71acfadd3da2" />
<img width="602" height="943" alt="Screenshot 2026-08-08 073537" src="https://github.com/user-attachments/assets/c59536d1-31fd-4493-8c39-709534c38935" />
<img width="605" height="936" alt="Screenshot 2026-08-08 073617" src="https://github.com/user-attachments/assets/fb883c26-ac02-495a-b8e2-8ae3a7499801" />
<img width="602" height="932" alt="Screenshot 2026-08-08 073702" src="https://github.com/user-attachments/assets/444adc30-fd66-4260-ad21-154e61ad60fb" />
<img width="600" height="940" alt="Screenshot 2026-08-08 073731" src="https://github.com/user-attachments/assets/2a544091-d1cc-4ae7-914d-8d935cc765ab" />
<img width="597" height="938" alt="Screenshot 2026-08-08 073801" src="https://github.com/user-attachments/assets/1cc08063-5727-4f4f-8adb-af1306590871" />
<img width="600" height="941" alt="Screenshot 2026-08-08 073900" src="https://github.com/user-attachments/assets/763069ec-3391-4f90-a71d-3b1566f857ea" />








