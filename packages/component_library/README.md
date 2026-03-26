# component_library

Shared reusable widgets and app theming for the template app.

## Exports

The package currently exposes:

- `AppTheme`
- `AppTypography`
- `AppPrimaryButton`

Import the package with:

```dart
import 'package:component_library/component_library.dart';
```

## Assets And Theme

- Fonts are bundled in `assets/fonts/` and registered under the `AppSans` family.
- `AppTheme.light()` and `AppTheme.dark()` provide the shared Material 3 theme used by the app.

## Storybook

A dedicated Storybook host lives in `example/` so component development stays isolated from the production app.

Run it from the package directory:

```sh
cd example
flutter run
```

The initial catalog includes:

- `Foundation/Theme Preview`
- `Buttons/AppPrimaryButton`

Add new stories in `example/lib/stories.dart` as reusable widgets are added under `lib/src/`.
