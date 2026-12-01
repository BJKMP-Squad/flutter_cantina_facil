# AGENTS.md

Single Flutter app (package `flutter_cantina_facil`). `lib/main.dart` initializes Supabase from `SUPABASE_URL`/`SUPABASE_ANON_KEY` (`String.fromEnvironment`) and runs `CantinaFacilApp` (`lib/app/app.dart`) with go_router (`/inicio`, `/dados`, `/historico`, `/sem-sessao`). Feature code lives in `lib/features/responsavel/` (Clean Architecture + Riverpod 3 codegen); shared theme in `lib/app/theme/` and reusable widgets in `lib/core/ui/`. Legacy standalone widgets remain in `lib/app/src/core/ui/` (shared `App*`/`AppColors` plus the `vendas/` set) and are not imported by the new app.

## Commands

- `flutter pub get` — install dependencies.
- `dart run build_runner build` — regenerate Riverpod providers (`.g.dart`).
- `flutter analyze` — currently clean (0 issues) on Flutter 3.50.1 / Dart 3.14.0.
- `flutter test` — all tests; single test: `flutter test test/widget_test.dart`.
- `flutter run -d chrome --dart-define-from-file=.env` — web target; use `flutter run -d <android-device> --dart-define-from-file=.env` for Android.
- VS Code: `.vscode/launch.json` already passes `--dart-define-from-file=.env` in the **Cantina Fácil**, **Cantina Fácil (Chrome)** and **Cantina Fácil (release)** configurations.
- `flutter widget-preview start` — serves the Widget Previewer for `@Preview` functions; build cache lives in gitignored `.widget_preview/`.

## Repo facts

- Dart SDK constraint is `^3.13.3`; do not downgrade the SDK or rewrite newer Dart syntax to older forms.
- Root `.env` is JSON with `SUPABASE_URL` and `SUPABASE_ANON_KEY`; it is untracked and gitignored. Never commit or print its values. `.env.example` contains placeholders only, and `.vscode/launch.json` contains no secrets.
- Only `android/` and `web/` platforms are scaffolded (`.metadata`); no `ios/`, `macos/`, `linux/`, or `windows/` — run `flutter create . --platforms=<name>` before targeting them.
- Analyzer excludes `build/**`, `android/**`, `web/**`; lint/format changes should target `lib/` and `test/`.
- `test/widget_test.dart` pumps `CantinaFacilApp` with fake session/repository overrides (`test/support/`); there is no counter demo anymore.
