<<<<<<< HEAD
# BkashClone
=======
# bKash Clone

A local-first Flutter learning project. No remote API is used.

## Architecture

The app is organized by feature. Each feature that needs business logic should contain `data`, `domain`, and `presentation` layers. Shared application services belong under `lib/core`; app-wide startup and configuration belong under `lib/app`.

```text
lib/
  app/                 App root and configuration
  core/
    errors/            Shared failures and error hooks
    gen/               Generated asset references (do not edit)
    storage/           Local persistence abstraction and adapter
    theme/             App colors and Material theme
  features/
    <feature>/
      data/
      domain/
      presentation/
```

## Assets and fonts

Images and SVGs are declared from `assets/images/` and `assets/logos/`. Montserrat is registered as the app font family. FlutterGen creates typed asset references in `lib/core/gen/`.

Regenerate references after changing assets or the Flutter asset configuration:

```sh
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

Use `flutter pub run build_runner watch` while iterating on assets.

## Local persistence

Features should depend on the `LocalStorage` interface and receive its adapter from the app composition root. The current adapter uses `SharedPreferencesAsync` for simple non-sensitive values. It is suitable for preferences and a demo session flag; it must not store a real PIN or other secrets.
>>>>>>> dc9a777 (feat: Initlizie the project)
