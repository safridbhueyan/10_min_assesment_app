# Notice 101

A calm, clear, and scannable single-screen student notice board built with Flutter, Dart 3, Riverpod (with `riverpod_annotation` codegen), `go_router`, `dio`, `freezed`, and `easy_localization` (English & Bangla).

## Features

- **Single-screen notice board** with in-place card expansion (no separate detail screen).
- **Unread stands out without colour alone**: unread cards combine bold typography, a leading indicator dot, a `"New"` badge, a crisp surface/border, and an accented category icon box; read cards fade back cleanly.
- **Optimistic updates with kind rollback**:
  - Tapping an unread notice expands it in place and marks it read immediately while decrementing the unread count badge at once.
  - `"Mark all read"` updates all notices optimistically.
  - Failed saves roll back to the previous state and show a friendly snackbar with a **Retry** action (never raw errors).
  - Double-tap protection prevents duplicate concurrent saves.
- **Persistent read state**: read flags are kept in memory inside the mock API and persisted in `SharedPreferences`, surviving app restarts.
- **All three required states**:
  - **Loading**: pulsing skeleton placeholders visible for the 5-second mock GET delay.
  - **Empty**: friendly empty views for both an empty feed (`"No notices yet"`) and an empty Unread filter (`"You're all caught up"`).
  - **Error**: friendly error view with a **Retry** button triggered by turning off the internet connection or arming the one-time debug fault switch.
- **Bonus features included**:
  - Category filter chips (`Exams`, `Classes`, `General`) alongside `All` and `Unread` (with unread count badge).
  - Swipe left/right on any notice to toggle read/unread with an **Undo** snackbar.
  - Tappable attachment chip on notices that include a link.
- **Localization & Theme**:
  - Full English (`en`) and Bangla (`bn`) support via `easy_localization` with zero hard-coded user text.
  - Light and dark mode driven strictly by `ThemeExtension` color and spacing tokens (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`).
  - Zero `setState` calls — all state is managed with Riverpod.

## Folder Architecture

```text
lib/
  main.dart
  app.dart
  core/
    constants/        # Delays, asset paths, storage keys
    debug/            # One-time debug fault switches (Riverpod)
    network/          # Connectivity-backed NetworkChecker
    router/           # go_router configuration
    storage/          # SharedPreferences provider
    theme/            # Material 3 light/dark themes + Color/Spacing ThemeExtensions
  features/
    notices/
      domain/         # Pure entities (Freezed), failures, repository contract
      data/           # DTOs, Dio MockNoticeApiAdapter, local storage, repository impl
      presentation/   # Riverpod NoticesController/NoticesState, NoticesScreen, widgets
assets/
  mock/notices.json   # 12 bilingual student notices
  translations/       # en.json & bn.json
```

Screens and presentation providers **never** import from `features/notices/data/`. `noticeRepositoryProvider` is declared in `domain/` and bound to `NoticeRepositoryImpl` in `main.dart` via `ProviderScope` overrides.

## How to Run

1. Install dependencies:
   ```bash
   flutter pub get
   ```
2. Generate Riverpod, Freezed, and JSON serialization code (already committed, re-run after edits):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
3. Run the app on a connected device or emulator:
   ```bash
   flutter run
   ```
4. Verify formatting, static analysis, and unit tests:
   ```bash
   dart format --output=none --set-exit-if-changed lib test
   flutter analyze
   flutter test
   ```

## Verifying States & Rollback

1. **Loading State (5-second delay)**:
   - Launch the app (or tap **Retry** from the error state). Skeleton placeholders remain visible during the 5-second mock `GET /notices` delay (`AppConstants.mockGetDelay`).
2. **Empty State**:
   - Either open the **Debug Controls** sheet (sliders icon in the AppBar) and enable **Simulate empty response**, then pull to refresh;
   - Or comment out the `filtered` assignment in `lib/features/notices/data/datasources/mock_notice_api_adapter.dart` (`_handleGetNotices`) and pass `const []`.
   - For the Unread empty state (`"You're all caught up"`), mark all notices read and select the **Unread** chip.
3. **Error State**:
   - Turn off Wi-Fi / mobile data (airplane mode) and pull to refresh (or relaunch), then reconnect and tap **Retry**.
   - Or arm **Fail next load once** in **Debug Controls** and pull to refresh.
4. **Save Failed (Rollback)**:
   - Arm **Fail next save once** in **Debug Controls**, then tap an unread notice or tap **Mark all read**. The UI updates optimistically, rolls back after ~500 ms, and shows the dark snackbar with **RETRY**.

## Key Decisions

- **Dio `HttpClientAdapter` for the Mock API**: Implementing `MockNoticeApiAdapter` as a real `HttpClientAdapter` lets the repository and remote datasource use real `Dio` calls (`GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/read-all`) so swapping in a real backend later only requires replacing the adapter.
- **Strict layer isolation via Riverpod overrides**: Declaring `noticeRepositoryProvider` in `domain/` and overriding it in `main.dart` keeps `presentation/` completely decoupled from `data/` and makes controller unit testing trivial.
- **Keeping expanded notices visible on the Unread tab**: Tapping an unread notice while filtered to **Unread** decrements the unread badge immediately, but keeps that expanded card visible until collapsed or the filter changes so the notice does not disappear while the student is reading it.
- **Typed one-shot feedback events**: `NoticesState.feedbackEvent` paired with `ref.listen` in `NoticesScreen` handles Retry and Undo snackbars cleanly without passing `BuildContext` into controllers or using `setState`.

## What Was Cut

- **Real URL launching for attachments**: Tapping an attachment chip shows a localized confirmation snackbar rather than adding `url_launcher`, since all URLs in the mock JSON are fictional.
- **Relative timestamp calculations against a live clock**: Mock `published_at` values are `HH:mm:ss` strings without dates, so they are formatted cleanly as `h:mm AM/PM` rather than fabricating synthetic relative dates.

## What I Would Do With More Time

- Add golden tests and full widget/integration tests covering Light/Dark mode and English/Bangla layouts.
- Add pagination/cursor support and real HTTP caching with ETags when moving from mock data to a live backend.
- Add subtle haptic feedback on swipe-to-toggle and mark-all-read actions, plus accessibility semantics announcements for screen readers when the unread count changes.

## AI Usage Log

Prompts used during development (in order):

1. **Prompt 1**:
   > use my folder architecture the one i use for other fluter project and maek this [full Notice 101 brief, mock JSON data, and 2 wireframe images] dont use setstate use riverpod for state maegment
2. **Prompt 2**:
   > do it
3. **Prompt 3**:
   > make the design bit more apealing
# 10_min_assesment_app
