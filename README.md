# bKash Clone

A local-first Flutter learning project. No remote API is used.

## Architecture

The app is organized by feature. Each feature that needs business logic should contain `data`, `domain`, and `presentation` layers. Shared application services belong under `lib/core`; app-wide startup and configuration belong under `lib/app`.

```text
lib/
  app/                 App root, routing, and dependency composition
  core/
    appdatabase/       SQLite database and schema
    errors/            Shared failures and error hooks
    gen/               Generated asset references (do not edit)
    theme/             App colors and Material theme
    widgets/           Reusable app-wide widgets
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

Run `dart run build_runner watch` while iterating on assets.

## Local persistence

The auth feature uses the SQLite database in `lib/core/appdatabase/`. It stores one registered user's name and phone number on the device. PIN persistence and verification are not implemented; the PIN field is presentation only until its local demo behavior is specified.
