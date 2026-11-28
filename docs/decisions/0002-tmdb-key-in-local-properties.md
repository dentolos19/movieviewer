# 0002. TMDB Key in Local Properties

- Status: Accepted
- Date: 2026-11-28

## Context

The conventions list configuration in `.env.template` and load it from `.env`. The app needs a TMDB API key, but an Android app cannot read the developer's environment at runtime; the value has to be compiled into the APK.

## Decision

Read `TMDB_API_KEY` from the ignored `local.properties` file in [`app/build.gradle.kts`](../../app/build.gradle.kts) and expose it as `BuildConfig.TMDB_API_KEY`, which [`Constants.kt`](../../app/src/main/java/com/it2161/s231292a/movieviewer/Constants.kt) passes to every request. `local.properties` is the standard Android place for machine-specific values, such as `sdk.dir`. No `.env.template` is kept because the code reads no environment variables.

## Consequences

- Setup documents the key in the README instead of `.env.template`.
- A missing key builds successfully but every TMDB request fails.
- The key ships inside the APK, which is acceptable for coursework but not for a public release.
