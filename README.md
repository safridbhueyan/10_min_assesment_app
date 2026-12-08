# Notice 101

A calm, clear, and scannable single-screen student notice board built with **Flutter**, **Dart 3**, **Riverpod** (`riverpod_annotation` codegen), **`go_router`**, **`dio`**, **`freezed`**, and **`easy_localization`** (English & Bangla).

---

## Table of Contents

- [Overview](#overview)
- [Tech Stack](#tech-stack)
- [Folder Architecture](#folder-architecture)
- [Architecture & Layer Rules](#architecture--layer-rules)
- [Mock API Contract](#mock-api-contract)
- [Getting Started](#getting-started)
- [Verifying All States & Rollback](#verifying-all-states--rollback)
- [Design System](#design-system)
- [Screenshots & Screen Recording](#screenshots--screen-recording)
- [Key Decisions](#key-decisions)
- [What Was Cut](#what-was-cut)
- [What I Would Do With More Time](#what-i-would-do-with-more-time)
- [AI Usage Log](#ai-usage-log)

---

## Overview

**Notice 101** lets students scan school notices on a single screen without navigating away:

- **Unread stands out without colour alone**: unread cards combine a 4px teal accent bar, bold title, gradient category icon box, soft elevation shadow, and a `"New"` dot-pill badge; read cards visually fade back.
- **In-place expansion & instant optimistic read**: tapping a notice expands it in place to reveal the full text (and optional attachment chip) while marking it read immediately and decrementing the unread badge at once.
- **Kind rollback on failure**: if saving fails (single notice or `"Mark all read"`), the UI rolls back cleanly to its previous read state and displays a friendly snackbar with a **Retry** action — never raw errors.
- **Double-tap protection**: in-flight mutations are tracked per notice ID and for bulk mark-all-read so rapid taps never fire duplicate requests.
- **Persistent read state**: read flags live in memory inside the mock API and are persisted to `SharedPreferences`, surviving app restarts.
- **Bonus features included**:
  - Category filter pills (`Exams`, `Classes`, `General`) alongside `All` and `Unread` (with unread count badge).
  - Swipe left/right on any notice card to toggle read/unread with an **Undo** snackbar.
  - Tappable attachment chip on notices that include a link.
- **Bilingual & Theme-aware**: full **English (`en`)** and **Bangla (`bn`)** localization with zero hard-coded user strings, plus **Light** and **Dark** themes driven strictly by `ThemeExtension` tokens.
- **Zero `setState`**: 100% of app state is managed through Riverpod.

---

## Tech Stack

| Category | Package / Tool |
| --- | --- |
| Framework | Flutter (latest stable), Dart 3 |
| State Management | `flutter_riverpod`, `riverpod_annotation`, `riverpod_generator` |
| Models & Serialization | `freezed`, `freezed_annotation`, `json_annotation`, `json_serializable` |
| Routing | `go_router` |
| Networking & Mock API | `dio` (custom `HttpClientAdapter`), `connectivity_plus` |
| Local Persistence | `shared_preferences` |
| Localization | `easy_localization` (English & Bangla) |

---

## Folder Architecture

```text
assesment/
├── assets/
│   ├── mock/
│   │   └── notices.json                        # 12 bilingual student notices (EN + BN)
│   └── translations/
│       ├── en.json                             # English UI strings
│       └── bn.json                             # Bangla UI strings
│
├── lib/
│   ├── main.dart                               # App bootstrap, EasyLocalization, ProviderScope overrides
│   ├── app.dart                                # MaterialApp.router wired to theme, locale, and go_router
│   │
│   ├── core/
│   │   ├── constants/
│   │   │   └── app_constants.dart              # Delays (5s GET / 500ms POST), asset paths, storage keys
│   │   ├── debug/
│   │   │   └── debug_fault_provider.dart       # One-time fault toggles (fail load / fail save / empty)
│   │   ├── network/
│   │   │   └── network_checker.dart            # Connectivity-backed online/offline check
│   │   ├── router/
│   │   │   └── app_router.dart                 # Single-screen go_router setup
│   │   ├── storage/
│   │   │   └── shared_preferences_provider.dart# SharedPreferences Riverpod provider
│   │   └── theme/
│   │       ├── app_colors_extension.dart       # Light & Dark semantic color tokens
│   │       ├── app_spacing_extension.dart      # Spacing & border-radius tokens
│   │       ├── app_theme.dart                  # Material 3 ThemeData + BuildContext helpers
│   │       └── theme_mode_provider.dart        # Persisted light/dark ThemeMode notifier
│   │
│   └── features/
│       └── notices/
│           ├── domain/
│           │   ├── entities/
│           │   │   ├── notice.dart             # Freezed Notice entity + locale helpers
│           │   │   ├── notice_category.dart    # Category enum (classes, exams, general)
│           │   │   └── notice_filter.dart      # Read filter enum (all, unread)
│           │   ├── failures/
│           │   │   └── notice_failure.dart     # Sealed domain failures (network, save, unknown)
│           │   └── repositories/
│           │       └── notice_repository.dart  # Abstract NoticeRepository + Riverpod provider
│           │
│           ├── data/
│           │   ├── datasources/
│           │   │   ├── mock_notice_api_adapter.dart  # Dio HttpClientAdapter implementing mock endpoints
│           │   │   ├── notice_local_datasource.dart  # SharedPreferences read-state persistence
│           │   │   └── notice_remote_datasource.dart # Dio HTTP client wrapper
│           │   ├── models/
│           │   │   └── notice_dto.dart         # Freezed + json_serializable DTO with toDomain()
│           │   ├── providers/
│           │   │   └── notice_data_providers.dart    # Data-layer Riverpod providers
│           │   └── repositories/
│           │       └── notice_repository_impl.dart   # Concrete NoticeRepository implementation
│           │
│           └── presentation/
│               ├── providers/
│               │   ├── notices_state.dart      # Freezed NoticesState + NoticeFeedbackEvent
│               │   └── notices_controller.dart # Riverpod controller (optimistic updates + rollback)
│               ├── screens/
│               │   └── notices_screen.dart     # Main Notice 101 screen (zero data-layer imports)
│               └── widgets/
│                   ├── debug_fault_sheet.dart  # Bottom sheet for one-time fault switches & reset
│                   ├── notice_card.dart        # Expandable notice card + swipe-to-toggle + attachment
│                   ├── notice_empty_view.dart  # Empty list & "You're all caught up" view
│                   ├── notice_error_view.dart  # Friendly error state with Retry button
│                   ├── notice_filter_bar.dart  # All / Unread + category filter pills
│                   └── notice_skeleton_list.dart # Pulsing card-shaped loading skeletons
│
├── test/
│   └── features/
│       └── notices/
│           ├── data/
│           │   └── mock_notice_api_adapter_test.dart # Mock API, persistence, offline & fault tests
│           └── presentation/
│               └── notices_controller_test.dart      # Optimistic update, rollback, double-tap & filter tests
│
├── pubspec.yaml
└── README.md
```

---

## Architecture & Layer Rules

```text
presentation/  ──▶  domain/  ◀──  data/
                       ▲
                       │ (bound in main.dart via ProviderScope.overrides)
```

- **Strict layer isolation**: `features/notices/presentation/` (both screens and controllers) **never** imports from `features/notices/data/`.
- **Dependency inversion with Riverpod**: `noticeRepositoryProvider` is declared in `domain/repositories/notice_repository.dart` and overridden in `lib/main.dart` with `noticeRepositoryImplProvider` from `data/`.
- **One-shot UI feedback without `BuildContext` in notifiers**: `NoticesState.feedbackEvent` emits typed snackbar events consumed via `ref.listen` in `NoticesScreen`.

---

## Mock API Contract

Implemented via `MockNoticeApiAdapter` (a Dio `HttpClientAdapter`) backed by `assets/mock/notices.json`, in-memory state, and `SharedPreferences`:

| Method & Endpoint | Delay | Response (`200 OK`) | Notes |
| --- | --- | --- | --- |
| `GET /notices` | 5s | `{ server_time, notices: [...] }` | Returns all 12 notices with persisted read state |
| `GET /notices?filter=unread` | 5s | `{ server_time, notices: [...] }` | Returns only notices where `is_read: false` |
| `POST /notices/{id}/read` | 500ms | `{ id, is_read: true }` | Marks one notice read in memory & local storage |
| `POST /notices/{id}/unread` | 500ms | `{ id, is_read: false }` | Supports swipe-to-unread and Undo |
| `POST /notices/read-all` | 500ms | `{ updated: <count> }` | Marks all notices read in memory & local storage |

---

## Getting Started

### Prerequisites

- Flutter SDK (latest stable, Dart 3)
- Android Emulator, iOS Simulator, or physical device

### Setup & Run

```bash
# 1. Install dependencies
flutter pub get

# 2. (Optional) Re-run code generation after editing @riverpod or @freezed classes
dart run build_runner build --delete-conflicting-outputs

# 3. Launch the app
flutter run
```

### Code Quality & Tests

```bash
# Format check
dart format --output=none --set-exit-if-changed lib test

# Static analysis
flutter analyze

# Unit tests
flutter test
```

---

## Verifying All States & Rollback

1. **Loading State (5-second delay)**
   - Launch the app (or tap **Retry** from the error view). Pulsing skeleton cards remain visible for the full 5-second `GET /notices` delay (`AppConstants.mockGetDelay`).
2. **Empty State**
   - Open **Debug Controls** (sliders icon in the top-right AppBar), enable **Simulate empty response**, and pull to refresh; **or** in `lib/features/notices/data/datasources/mock_notice_api_adapter.dart`, replace `filtered` with `const []` inside `_handleGetNotices`.
   - For the Unread empty view (`"You're all caught up"`), mark all notices read and select the **Unread** filter chip.
3. **Error State**
   - Turn off Wi-Fi / mobile data (airplane mode) and pull to refresh (or relaunch), then reconnect and tap **Retry**; **or** arm **Fail next load once** in **Debug Controls** and pull to refresh.
4. **Save Failed (Optimistic Rollback)**
   - Open **Debug Controls** and arm **Fail next save once**, then tap an unread notice or tap **Mark all read**. The UI updates optimistically, rolls back after ~500 ms, and shows a dark snackbar with a **RETRY** action.

---

## Design System

| Token | Light Mode | Dark Mode | Usage |
| --- | --- | --- | --- |
| Primary | `#0891B2` | `#22B8CF` | Active chips, unread accents, `"New"` text, Retry button |
| Primary Soft | `#E6F6FA` | `#123440` | Icon box tint, unread badge pill, summary bar gradient |
| Ink | `#0F2530` | `#F1F5F9` | Headings, unread titles, body copy |
| Danger | `#E5484D` | `#F06569` | Error icon, armed debug badge |

---

## Screenshots & Screen Recording

### Screenshots

<table>
  <tr>
    <td align="center"><img src="https://github.com/user-attachments/assets/2c6efd8a-8b8b-4b12-a611-debe0f71fc8b" width="180" alt="Screenshot 1" /></td>
    <td align="center"><img src="https://github.com/user-attachments/assets/012e76b3-71de-4238-b94b-fe43cc0481cf" width="180" alt="Screenshot 2" /></td>
    <td align="center"><img src="https://github.com/user-attachments/assets/46a8da15-7d08-49e8-a61d-7c71b593d072" width="180" alt="Screenshot 3" /></td>
    <td align="center"><img src="https://github.com/user-attachments/assets/170ed8ca-d3bc-4c44-ae58-b86ffb602480" width="180" alt="Screenshot 4" /></td>
    <td align="center"><img src="https://github.com/user-attachments/assets/2ad531a1-a837-4287-9574-564dad82e4a3" width="180" alt="Screenshot 5" /></td>
  </tr>
</table>

### Screen Recording

https://github.com/user-attachments/assets/0dc4f370-5fd3-4086-ba65-0fe01f848f8f

---

## Key Decisions

- **Dio `HttpClientAdapter` instead of a plain fake repository**: exercises real `Dio` request/response serialization (`NoticeDto`) and error mapping (`DioException` -> `NoticeFailure`), so swapping to a live backend requires only replacing the adapter.
- **Keeping expanded notices visible under the Unread filter**: when reading an unread notice on the **Unread** tab, the unread badge decrements immediately while the expanded card remains visible until collapsed or the filter changes, preventing content from vanishing mid-read.
- **No `setState` anywhere**: all UI state (filters, expanded IDs, in-flight IDs, theme mode, debug faults, and snackbar feedback events) is driven by Riverpod.

---

## What Was Cut

- **External URL launcher for attachments**: tapping an attachment chip shows a localized confirmation snackbar rather than adding `url_launcher`, since all URLs in the mock data are fictional.
- **Relative date/time formatting**: mock `published_at` strings only contain `HH:mm:ss` without calendar dates, so they are displayed cleanly as `h:mm AM/PM`.

---

## What I Would Do With More Time

- Add golden tests and widget tests covering Light/Dark themes and English/Bangla text scaling.
- Add pagination and HTTP ETag caching when connecting to a production API.
- Add subtle haptic feedback on swipe-to-toggle and semantic screen-reader announcements when the unread count changes.

---


## AI Usage Log

Prompts used during development:

1. **Prompt 1 — Architecture & Core Implementation**:
   > Build the single-screen **Notice 101** student notice board in Flutter (Dart 3) using a feature-first clean architecture (`lib/core/` and `lib/features/notices/{domain,data,presentation}`) where presentation never imports the data layer. Use `flutter_riverpod` (`riverpod_annotation` codegen, zero `setState`), `go_router`, `dio` with a custom `HttpClientAdapter` mock API (5-second GET delay, in-memory + `SharedPreferences` read-state persistence, offline detection, and one-time debug fault switches), `freezed`, and `easy_localization` (English & Bangla with no hard-coded strings). Implement Loading skeletons, Empty states (`"No notices yet"` and `"You're all caught up"`), Error state with Retry, in-place card expansion, optimistic mark-as-read and mark-all-read with rollback + double-tap protection, category filter chips, swipe-to-toggle with Undo, attachment chips, and Light/Dark theme extensions using `#0891B2`, `#E6F6FA`, `#0F2530`, and `#E5484D`.
2. **Prompt 2 — Visual Polish & Runtime Fix**:
   > Refine the visual design while keeping the calm, scannable mood: frame AppBar controls cleanly, add an unread summary bar with a dedicated `"Mark all read"` pill, elevate unread cards with a left accent strip and tonal category micro-pill while letting read cards recede, switch the filter bar to a compact single-row horizontal scroll, and wrap the `SwitchListTile` group inside `Material` in the debug bottom sheet to fix the Material 3 `ListTile` ink splash assertion.
3. **Prompt 3 — Cleanup, Verification & GitHub Documentation**:
   > Remove unnecessary inline comments from handwritten Dart files while keeping codegen headers intact, verify `dart format`, `flutter analyze`, and unit tests pass cleanly, and write a structured GitHub `README.md` with the folder tree, architecture rules, mock API contract, state verification steps, side-by-side screenshots, and screen recording.
