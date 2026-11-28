# 0001. Kotlin Android App

- Status: Accepted
- Date: 2026-11-28

## Context

The project conventions prefer TypeScript web applications with TanStack Start, Drizzle, and Bun. Movie Viewer was built for a Nanyang Polytechnic Android module that required a native Android app with local persistence, camera access, and offline support.

## Decision

Keep the app as a native Android app written in Kotlin with Jetpack Compose and Material 3, built with Gradle and the Android Gradle Plugin. It uses Room for local data, DataStore for favorites, Retrofit for the TMDB API, and CameraX for profile pictures. A web or cross-platform rewrite was not considered because the module required native Android.

## Consequences

- The `Justfile` wraps `./gradlew` and `adb` instead of Bun, and `just check` runs Android lint with a debug build because no Kotlin formatter is configured.
- Building needs the Android SDK and a JDK, and `just start` needs a connected device or emulator.
- The project is archived, so dependencies and SDK levels stay as they were.
