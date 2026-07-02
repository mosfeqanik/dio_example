---
name: Splash + Album App
overview: "3-page Flutter app: splash screen, album list fetching via Dio, album detail screen. Full file tree under lib/."
todos:
  - id: 1
    content: Add dio to pubspec.yaml
    status: in_progress
  - id: 2
    content: Create lib/models/album_model.dart
    status: pending
  - id: 3
    content: Create lib/services/api_service.dart
    status: pending
  - id: 4
    content: Create lib/pages/splash_screen.dart
    status: pending
  - id: 5
    content: Create lib/pages/album_list_screen.dart
    status: pending
  - id: 6
    content: Create lib/pages/album_detail_screen.dart
    status: pending
  - id: 7
    content: Replace lib/main.dart with MaterialApp + Splash home
    status: pending
isProject: false
---

## Plan: 3-Page Albums App with Dio

**TL;DR**: Scaffold `lib/` with `models/`, `services/`, `pages/` folders; add `dio` to `pubspec.yaml`; wire `SplashScreen` → `AlbumListScreen` → `AlbumDetailScreen` via Navigator; `ApiService.fetchAlbums()` calls `https://jsonplaceholder.typicode.com/albums/`.

**Steps**
1. **Add dio dependency** in `pubspec.yaml` under `dependencies`.
2. **Create `lib/models/album_model.dart`** — `Album` class with `fromJson` factory.
3. **Create `lib/services/api_service.dart`** — Dio client + `fetchAlbums()` returning `List<Album>`.
4. **Create `lib/pages/splash_screen.dart`** — shows logo + 2s delay, then `pushReplacement` to list.
5. **Create `lib/pages/album_list_screen.dart`** — `FutureBuilder` over `fetchAlbums()`, `ListView.builder`, tap navigates to detail.
6. **Create `lib/pages/album_detail_screen.dart`** — shows selected album fields.
7. **Replace `lib/main.dart`** — `MaterialApp` home set to `SplashScreen`.

**Relevant files**
- `pubspec.yaml` — add `dio: ^5.4.0`
- `lib/main.dart` — entry, set home to splash
- `lib/models/album_model.dart` — new
- `lib/services/api_service.dart` — new
- `lib/pages/splash_screen.dart` — new
- `lib/pages/album_list_screen.dart` — new
- `lib/pages/album_detail_screen.dart` — new

**Diagrams**

```mermaid
flowchart LR
  A["main.dart"] --> B["SplashScreen"]
  B -->|2s pushReplacement| C["AlbumListScreen"]
  C -->|GET /albums via Dio| D["ApiService"]
  D -->|JSON list| C
  C -->|push| E["AlbumDetailScreen"]
```

**Verification**
1. `flutter pub get` resolves `dio`.
2. `flutter run` boots splash → list shows 100 albums → tap navigates to detail.
3. Disable network → list shows error message (no crash).
