# Notice 101

Single-screen notice board app for iOS and Android built with Flutter and MVVM.

## How to run

```bash
cd notice_101
flutter pub get
flutter run
```

Run checks:

```bash
flutter analyze
flutter test
```

## Key decisions

- **MVVM + Clean layers**: `features/notices/{data,domain,presentation}`. UI views and widgets only talk to `NoticesViewModel` and never import `data/`.
- **Mock API**: Implemented via a custom Dio `HttpClientAdapter` (`MockNoticeDioAdapter`) backed by `assets/mock/notices.json`, with in-memory state and `SharedPreferences` persistence for read flags.
- **Optimistic read & rollback**: Tapping an unread notice expands it in place and marks it read immediately. In-flight IDs guard against double taps, and any failed save rolls back to unread with a retry snackbar.
- **Debug controls**: Tap the tune icon in the app bar (or long-press the title) to toggle fail-once load/save, 5s vs 0.5s delay, empty response, EN/BN locale, dark mode, or reset read flags.

## What was cut

- Attachment chips display the link in a snackbar instead of opening an external browser.

## With more time

- Add widget and golden tests covering all states in light/dark mode and EN/BN.
- Wire attachment links with `url_launcher`.

## AI usage log

All 11 development prompts are logged sequentially in [`prompts.txt`](prompts.txt), covering architecture planning, project setup, mock Dio API & persistence, MVVM ViewModel, UI states, debug controls, unit tests, and final brief verification.
