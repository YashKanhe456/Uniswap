# Dependencies

Every package in `pubspec.yaml`, grouped by purpose, with what it's actually used for in this app. Platform-specific "sibling" packages (e.g. `image_picker_android`, `image_picker_ios`) are listed once under their parent since they're pulled in automatically and never imported directly.

## Backend (Supabase)

| Package | Used for |
|---|---|
| `supabase_flutter` | The Supabase client — auth, database queries, and storage all go through this. Initialized once in `lib/backend/supabase/supabase.dart`. |
| `supabase` | Lower-level Supabase client that `supabase_flutter` builds on. Not imported directly by app code. |
| `flutter_dotenv` | Loads `SUPABASE_URL` / `SUPABASE_ANON_KEY` from `.env` at startup (see `lib/main.dart`), so credentials aren't hardcoded in source. |
| `gotrue`, `postgrest`, `realtime_client`, `storage_client` | Sub-clients that `supabase_flutter` depends on internally (auth, database queries, realtime subscriptions, file storage). The app talks to these exclusively through `supabase_flutter`, never imports them directly. |

## Navigation

| Package | Used for |
|---|---|
| `go_router` | All in-app routing/navigation. The full route table lives in `lib/flutter_flow/nav/nav.dart`. |
| `page_transition` | Custom page-transition animations for some navigation flows. |
| `provider` | Dependency injection for a couple of app-wide values (theme, animations) via `ChangeNotifierProvider`. |

## UI / Design

| Package | Used for |
|---|---|
| `google_fonts` | The app's typography (Inter/Sora font families) via `FlutterFlowTheme`. |
| `font_awesome_flutter` | Icon set used alongside Material Icons in a few places. |
| `flutter_animate` | Page-load and interaction animations (`.animateOnPageLoad()` calls throughout the screens). |
| `auto_size_text` | Text that shrinks to fit its container instead of overflowing/wrapping. |
| `smooth_page_indicator` | The dot indicator under the photo carousel on the ad-details screen. |
| `flutter_blurhash`, `octo_image` | Blurred placeholder images while network photos load. |
| `from_css_color` | Parses CSS-style color strings (used by the theme system). |
| `cupertino_icons` was removed — the app only uses Material icons. |

## Images, Files & Media

| Package | Used for |
|---|---|
| `cached_network_image` | Loads and caches ad/profile photos from Supabase Storage URLs. |
| `image_picker` | Lets users pick a photo from their gallery/camera when posting an ad. |
| `file_picker` | General file selection (used by the upload helpers in `lib/flutter_flow/upload_data.dart`). |
| `video_player` | Plays video content if a listing includes one. |
| `mime_type` | Detects file MIME types during upload so Supabase Storage gets the right content-type. |
| `flutter_cache_manager` | Disk caching layer that `cached_network_image` relies on. |
| `path_provider` | Finds platform-appropriate temp/cache directories for file operations. |
| `sqflite` | Local SQLite disk-cache index used internally by `flutter_cache_manager`. |

## Web-specific

| Package | Used for |
|---|---|
| `flutter_web_plugins` | Enables clean (non-hash) URLs when running as a web app. |
| `webview_flutter`, `webviewx_plus` | Embeds an in-app web view (used for any external-link screens). |
| `pointer_interceptor` | Fixes a known Flutter-web bug where HTML-based widgets (like web views) swallow pointer events meant for Flutter widgets on top of them. |

## Storage & Preferences

| Package | Used for |
|---|---|
| `shared_preferences` | Persists small local settings (currently: saved theme mode — light/dark). |
| `plugin_platform_interface` | Low-level base class other plugins build their platform interfaces on; not used directly. |

## Utilities

| Package | Used for |
|---|---|
| `intl` | Date/number formatting. |
| `timeago` | "posted 2 hours ago"-style relative timestamps. |
| `json_path` | Reads nested values out of JSON API responses. |
| `collection` | Extra list/iterable helper methods from the Dart team. |
| `url_launcher` | Opens external links (mail/phone/web) from within the app. |
| `flutter_plugin_android_lifecycle` | Android lifecycle hooks other plugins depend on. |

## Dev dependencies (not shipped in the built app)

| Package | Used for |
|---|---|
| `flutter_test` | Flutter's testing framework. |
| `flutter_lints`, `lints` | Static-analysis rule sets (`flutter analyze`). |

## Version pins (`dependency_overrides`)

| Package | Why it's pinned |
|---|---|
| `http: 1.4.0` | Forces a specific `http` version so multiple packages that depend on it don't conflict. |
| `rxdart: 0.27.7` | Same — version-conflict resolution between packages that use reactive streams internally. |
| `uuid: ^4.0.0` | Same — resolves a transitive version conflict (no app code imports `uuid` directly). |

---

## Removed during cleanup

These were declared in `pubspec.yaml` but had **zero usage anywhere in `lib/`** (confirmed by grepping every file) — most look like leftover FlutterFlow scaffolding from features that were never built out:

- `app_links` / `app_links_platform_interface` — deep-linking support, never wired up
- `csslib` — unused CSS parser
- `functions_client` — Supabase Edge Functions client; the app doesn't call any Edge Functions
- `hive` — local key-value database, never used (app uses `shared_preferences` instead)
- `html` — unused HTML parser
- `stream_transform` — unused stream utility
- `cupertino_icons` — the app only uses Material icons, never `CupertinoIcons.*`

Also removed (Firebase → Supabase migration, see [PROJECT_OVERVIEW.pdf](PROJECT_OVERVIEW.pdf) for the full story): `firebase_core`, `firebase_auth`, `firebase_storage`, `cloud_firestore` and their platform-interface/web variants, plus `google_sign_in`/`sign_in_with_apple` (only used by Firebase social-login code that was removed since no screen actually called it).
