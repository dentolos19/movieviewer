# Agent Instructions

Movie Viewer is an archived Android app for browsing TMDB movies, built for a Nanyang Polytechnic module. It runs on Android 14 or newer and stores accounts, favorites, and a movie cache on the device.

## Commands

- `just setup`: Resolve dependencies.
- `just install`: Resolve the app's Gradle dependencies.
- `just start`: Install the debug build on the connected device or emulator and launch it.
- `just build`: Build the debug APK.
- `just check`: Run Android lint and build the debug APK.

## Stack

Kotlin with Jetpack Compose and Material 3, Navigation Compose, Room, DataStore, Retrofit with Gson, Coil, and CameraX, built with Gradle and the Android Gradle Plugin.

## Rules

- The Gradle wrapper scripts are not committed. Generate them with `gradle wrapper --gradle-version 8.13` before running any `just` recipe.
- The TMDB API key comes from `TMDB_API_KEY` in `local.properties` through `BuildConfig`, not from environment variables. See [0002](docs/decisions/0002-tmdb-key-in-local-properties.md).
- The Room database uses destructive migrations. Bump its version in [`Database.kt`](app/src/main/java/com/it2161/s231292a/movieviewer/data/Database.kt) when an entity changes.

## Documentation

- [Product Specifications](PRODUCT.md)
- [Design System](DESIGN.md)
- [Documentation Guidelines](docs/README.md)
