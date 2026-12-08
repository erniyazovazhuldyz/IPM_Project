# QazRoute mobile app (Flutter)

QazRoute is a hiking navigation app for trails around Almaty, Kazakhstan.
It shows verified trails with difficulty, distance and elevation, draws the
trail line on a map with the hiker's position, and opens a trail from the QR
code at the trailhead.

Jira board: [QAZ board](https://qazroute.atlassian.net/jira/software/projects/QAZ/boards/1)

## Features

**Must (MVP)**

| ID | Feature |
|---|---|
| US-01 | List of popular verified trails on Home, with search and difficulty filter |
| US-02 | Trail details: difficulty, distance, duration, elevation gain, max height, start point |
| US-03 | "Verified" label with the date of the last check |
| US-04 | Trail drawn as a line on the map |
| US-05 | My position marker (one reading when the map opens plus a "My location" button) |
| US-06 | Message with a Settings button when GPS is off or permission is denied |
| US-07 | Scan a QR code to open a trail (the code holds only the trail ID) |
| US-08 | "Route not found" for a wrong or unknown QR code, then back to Home |

**Should**

| ID | Feature |
|---|---|
| US-09 | Sign up / sign in by email and password; profile with photo, name and city |
| US-10 | Save a trail with the heart icon; "My routes" in Profile |

**Trails:** Karakungei (`karakungei`), Ayusai Waterfalls (`ayusai`),
Furmanov Peak (`furmanov-peak`). The text in brackets is the trail ID used in QR codes.

## Team

| Role | Person |
|---|---|
| Project Manager / Product Owner | Nuray Alimzhankyzy |
| Business Analyst | Raimbek Ayaulym |
| UI/UX Designer | Danelya Mubarakova |
| Backend / Flutter Developer | Zhuldyz Erniyazova |
| QA Engineer | Alua Sagdatova |

## What to install

1. **Flutter SDK 3.47.7** (the team's version): <https://docs.flutter.dev/get-started/install>.
   If Flutter is already installed: `cd ~/flutter && git checkout 3.47.7`.
   Check with `flutter --version` and `flutter doctor`.
2. **VS Code** with the extensions **Flutter** and **Dart**.
3. A device to run on, any of:
   - **Google Chrome** (easiest, no extra setup);
   - **Android**: Android Studio with an emulator, or a phone with USB debugging;
   - **iOS**: Xcode with a simulator, or an iPhone (macOS only).

Camera (QR) and GPS work best on a real phone.

## How to run

1. Open the folder `qaz-route-mobile-main` in VS Code
   (not the repository root: `pubspec.yaml` is here).
2. Install packages:
   ```
   flutter pub get
   ```
3. Create the backend config: copy `supabase.env.example.json` to
   `supabase.env.json` and paste the Supabase **Project URL** and **anon key**
   (ask the team, or use your own project, see below).
   This file is in `.gitignore` and is never committed.
4. Run:
   - **VS Code:** Run and Debug (Ctrl+Shift+D) → **"QazRoute (NEW Supabase)"** → F5.
   - **Terminal:**
     ```
     flutter run -d chrome --dart-define-from-file=supabase.env.json
     ```
     Replace `chrome` with your device ID from `flutter devices` to run on a phone.

Without `supabase.env.json` the app opens a "Backend is not configured" screen.

Android release build (APK):
```
flutter build apk --dart-define-from-file=supabase.env.json
```
The file appears in `build/app/outputs/flutter-apk/app-release.apk`.

## Setting up your own Supabase project

Needed only if you do not use the team's project.

1. supabase.com → **New project**.
2. **SQL Editor** → run these files one by one, in this order:
   1. `supabase/schema.sql`: table `routes` and a test row;
   2. `supabase/sprint2_migration.sql`: trail columns and the Karakungei trail;
   3. `supabase/data/furmanov-peak_supabase_insert.sql`: Furmanov Peak;
   4. `supabase/data/ayusai_supabase_insert.sql`: Ayusai Waterfalls;
   5. `supabase/sprint3_profiles.sql`: user profiles and the `avatars` photo storage;
   6. `supabase/us10_saved_routes.sql`: saved trails.

   Do not run `supabase/data/karakungei_supabase_insert.sql`: it is an old file
   for a table the app does not use.
3. **Authentication → Sign In / Providers → Email**: on. For testing you can
   turn off "Confirm email".
4. **Project Settings → API**: copy the Project URL and anon key into `supabase.env.json`.

## Tests

```
flutter test
```

Manual test cases:
- `docs/test_cases.md`: Home screen and trail data (TC-01…TC-03);
- `docs/sprint3_pair1.md`: sign in and profile (TC-04…TC-10, in Russian);
- `docs/us10_saved_routes.md`: saved trails (TC-11…TC-15, in Russian).

## Project structure

| Folder | Contents |
|---|---|
| `lib/src/widget/` | Screens: home, route details, map, QR, profile, sign in, saved routes |
| `lib/src/repository/` | Work with Supabase: trails, auth, profiles, saved routes |
| `lib/src/model/` | Data models (trail, profile) |
| `lib/src/router/` | Navigation (auto_route) |
| `assets/` | Icons and trail photos |
| `supabase/` | SQL for the database; `supabase/data/` has the raw trail data (GPX, GeoJSON, CSV) |
| `test/` | Automated tests |

Trail photos are bundled in `assets/trails`, so `preview_image_url` in the
database can be an `assets/...` path or a normal `https://` link.

## Tech stack

Flutter (Dart) · Supabase (PostgreSQL, Auth, Storage) · flutter_map with
OpenStreetMap · geolocator · mobile_scanner · auto_route
