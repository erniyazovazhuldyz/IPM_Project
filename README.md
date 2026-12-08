# QazRoute

QazRoute is a mobile hiking navigation app for trails around Almaty, Kazakhstan.
A hiker can browse verified trails, check difficulty, distance and elevation,
see the trail line and their own position on a map, and open a trail by scanning
the QR code at the trailhead.

Semester project for **IT Project Management (PjM 101)**, KBTU, Almaty. Group 18.

## Screenshots

| Home | Trail details | Map | Profile |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/home.png" width="200" alt="Home screen with three verified trails"> | <img src="docs/screenshots/details.png" width="200" alt="Trail details with Verified label"> | <img src="docs/screenshots/map.png" width="200" alt="Map with the trail line and my position"> | <img src="docs/screenshots/profile.png" width="200" alt="Profile tab before sign in"> |
## Features

### Must (MVP)

| ID | Feature | Status |
|---|---|---|
| US-01 | List of popular verified trails on Home, with search and difficulty filter | Done |
| US-02 | Trail details: difficulty, distance, duration, elevation gain, max height, start point | Done |
| US-03 | "Verified" label with the date of the last check | Done |
| US-04 | Trail drawn as a line on the map | Done |
| US-05 | My position marker (one reading on open plus a "My location" button) | Done |
| US-06 | Message with a Settings button when GPS is off or permission is denied | Done |
| US-07 | Scan a QR code to open a trail (the code holds only the trail ID) | Done |
| US-08 | "Route not found" for a wrong or unknown QR code, then back to Home | Done |

### Should

| ID | Feature | Status |
|---|---|---|
| US-09 | Sign up / sign in, profile with photo, name and city | Done (by email and password instead of phone) |
| US-10 | Save a trail with the heart icon; "My routes" in Profile | Done |

### Trails in the app

| Trail | QR / slug | Difficulty | Distance (one way) |
|---|---|---|---|
| Karakungei | `karakungei` | Easy | 1.5 km |
| Ayusai Waterfalls | `ayusai` | Moderate | 2.2 km |
| Furmanov Peak | `furmanov-peak` | Hard | 7.2 km |

## Tech stack

- **Mobile app:** Flutter (Dart), Android, iOS and web
- **Backend:** Supabase (PostgreSQL with row level security, Auth, Storage for avatars)
- **Map:** flutter_map with OpenStreetMap tiles
- **Location and QR:** geolocator, mobile_scanner
- **Navigation:** auto_route
- **Process and tools:** Scrum with 2-week sprints, Jira, GitHub, Figma

## Team

| Role | Person |
|---|---|
| Project Manager / Product Owner | Nuray Alimzhankyzy |
| Business Analyst | Raimbek Ayaulym |
| UI/UX Designer | Danelya Mubarakova |
| Backend / Flutter Developer | Zhuldyz Erniyazova |
| QA Engineer | Alua Sagdatova |

## Project management

- Jira board: [QAZ board](https://qazroute.atlassian.net/jira/software/projects/QAZ/boards/1)

## How to run

Setup steps, Supabase configuration and tests are described in
[qaz-route-mobile-main/README.md](qaz-route-mobile-main/README.md).

Short version:

```
cd qaz-route-mobile-main
flutter pub get
flutter run --dart-define-from-file=supabase.env.json
```

`supabase.env.json` holds the Supabase URL and anon key; copy it from
`supabase.env.example.json`. Without this file the app shows a setup message.
