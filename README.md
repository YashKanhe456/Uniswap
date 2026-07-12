# UniSwapnew

A Flutter marketplace + roommate-finder + club-directory app, backed by Supabase (auth, database, storage).

For the full picture — what each screen does, how everything is wired up, and what changed during the Firebase → Supabase migration — see [PROJECT_OVERVIEW.pdf](PROJECT_OVERVIEW.pdf) and [DEPENDENCIES.md](DEPENDENCIES.md).

## 1. Set up Supabase

1. Create a project at [supabase.com](https://supabase.com/dashboard) (or use an existing one).
2. In your project → SQL Editor, paste and run [`supabase_migration.sql`](supabase_migration.sql). It's safe to run on a fresh project.
3. In your project → Settings → API, copy the **Project URL** and the **anon/public key**.
4. In this repo, copy `.env.example` to `.env` and fill in those two values:
   ```
   SUPABASE_URL=https://your-project-ref.supabase.co
   SUPABASE_ANON_KEY=your-anon-public-key
   ```
   `.env` is git-ignored — it won't come through when you clone this repo. Every person running the app needs their own `.env` (or a copy of one that already has working values).

## 2. Install Flutter

Grab the stable channel from [flutter.dev](https://docs.flutter.dev/get-started/install). After installing, confirm your setup:

```
flutter doctor
```

Fix anything marked `[✗]` for the platform you want to run on (Android needs Android Studio + the Android SDK; iOS needs a Mac with Xcode; web just needs Chrome).

Then, in the project folder:

```
flutter pub get
```

## 3. Run it

### In a browser (fastest, no extra setup)

```
flutter run -d chrome
```

or pick "Chrome"/"Edge" from your IDE's device selector (see below).

### In VS Code

1. Install the **Dart** and **Flutter** extensions (Dart-Code.dart-code, Dart-Code.flutter) from the Extensions panel.
2. Open this folder in VS Code (`File → Open Folder`).
3. Click the device selector in the bottom-right status bar and choose a target (Chrome, an Android emulator, or a connected device).
4. Press **F5**, or use the Run panel → "Run and Debug", or run `flutter run` in the integrated terminal.

### In Android Studio

1. Install the **Flutter** plugin (`Settings/Preferences → Plugins → search "Flutter" → Install`) — this pulls in the Dart plugin automatically.
2. `File → Open`, select this project folder.
3. Set up an Android device: `Tools → Device Manager → Create Device` (a Pixel emulator is a safe default), or plug in a physical Android phone with USB debugging enabled.
4. Pick the device from the toolbar dropdown and click the green **Run** button (or Shift+F10).

The first build on any platform is slow (Flutter compiles everything from scratch) — subsequent runs and hot reload are fast.

## Project structure

- `lib/screens/` — every UI screen, one folder each
- `lib/backend/` — Supabase data layer (tables, storage)
- `lib/auth/` — authentication (Supabase-backed)
- `lib/flutter_flow/` — generated framework/utility layer (theme, buttons, navigation, animations)

Full breakdown in [PROJECT_OVERVIEW.pdf](PROJECT_OVERVIEW.pdf).
