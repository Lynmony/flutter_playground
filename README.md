# Flutter App Template

A practical Flutter starter for teams that want a modular app structure from day one instead of a single `lib/` folder that grows without boundaries.

The repository can be named `flutter_app_template` while the Flutter package name remains `app_template`.

## What This Template Includes

- Feature-first package layout under `packages/features/`
- Shared UI and theme package in `packages/component_library`
- Shared networking package in `packages/networking`
- Root app composition with `get_it` dependency injection
- Bottom-tab shell navigation with `go_router`
- App settings backed by `shared_preferences`
- English and Khmer localization support
- Widget tests across the root app and packages

## Current Demo Features

- `Home`: sample tabbed feature and detail route
- `Explore`: remote-data example wired through the shared networking layer
- `Settings`: theme mode, language selection, app version, and legal documents

## Quick Start

Prerequisites:

- Flutter SDK compatible with Dart `>=3.9.0 <4.0.0`
- A working iOS, Android, macOS, or web Flutter toolchain

Install dependencies across the workspace:

```sh
make get
```

Run the app:

```sh
flutter run
```

Run the app with runtime configuration overrides:

```sh
flutter run \
  --dart-define=API_BASE_URL=https://your-api.example.com \
  --dart-define=ENABLE_NETWORK_LOGS=true
```

## Runtime Configuration

The root app reads runtime values from `dart-define` in `lib/src/app/config/app_runtime_config.dart`.

Available values:

- `API_BASE_URL`
  Default: `https://jsonplaceholder.typicode.com`
- `ENABLE_NETWORK_LOGS`
  Default: `false`

Legal document URLs are still placeholder values in `lib/src/app/config/legal_document_config.dart`. Replace those before using this as a production base.

## Repository Layout

```text
.
├── lib/
│   └── src/app/
│       ├── bootstrap/     # root providers and app startup
│       ├── config/        # runtime and legal document config
│       ├── di/            # service registration
│       ├── router/        # shell routing
│       └── shell/         # shared tab shell
├── packages/
│   ├── component_library/ # theme, fonts, reusable widgets, storybook
│   ├── networking/        # Dio-based transport layer
│   └── features/
│       ├── home_feature/
│       ├── explore_feature/
│       └── settings_feature/
├── test/                  # root-level integration/widget coverage
└── makefile               # workspace commands
```

## Development Commands

Install package dependencies in every workspace:

```sh
make get
```

Analyze all packages:

```sh
make analyze
```

Run tests across the workspace:

```sh
make test
```

Format the repository:

```sh
make format
```

Open the component storybook:

```sh
cd packages/component_library/example
flutter run
```

## How The App Is Wired

Startup flow:

1. `lib/main.dart` ensures Flutter bindings and calls `configureDependencies()`.
2. `lib/src/app/di/service_locator.dart` registers app config, networking, repositories, preferences, and settings dependencies.
3. `lib/src/app/bootstrap/app_bootstrap.dart` creates the root `SettingsCubit`.
4. `lib/src/app/router/app_router.dart` builds the tab shell and delegates feature-owned routes to each package.

That split keeps the root app focused on composition while feature packages own their own UI, routes, state, DTOs, and repository logic.

## Adding A New Feature

When extending this template, prefer this pattern:

1. Create a new package under `packages/features/your_feature`.
2. Keep routes, state management, repository abstractions, DTOs, and UI inside that feature package.
3. Depend on `networking` for transport, not on raw Dio directly in the feature.
4. Register feature dependencies in the root service locator.
5. Add the feature to the shell router only if it needs top-level navigation.

This keeps features vertically owned and easier to test.

## Notes

- This repository already contains generated localization output under `lib/src/l10n/generated/` and similar feature-level generated folders.
- The shared component package has its own isolated example app for UI development.
- Some package-level READMEs are still placeholder files; the root README is the main source of truth for the repository today.
