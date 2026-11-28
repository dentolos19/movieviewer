<img alt="Movie Viewer" src="banner.png">

---

Movie Viewer is an Android app for browsing movies from [The Movie Database (TMDB)](https://www.themoviedb.org), built for a Nanyang Polytechnic module. Users create a local account, browse movie categories, search titles, read reviews, and keep a list of favorites.

The app is written in Kotlin with Jetpack Compose and caches movie lists, details, and reviews in a local Room database, so previously loaded content stays available offline.

## Features

- **Accounts**: Local registration, login, and a remembered session stored on the device.
- **Browsing**: Popular, Top Rated, Now Playing, and Upcoming lists with infinite scrolling and pull-to-refresh.
- **Search**: Title search against TMDB with skeleton loading and empty states.
- **Movie Details**: Poster, backdrop, tagline, overview, genres, rating, runtime, and revenue.
- **Reviews**: TMDB reviews for each movie, cached for offline reading.
- **Favorites**: Saved movies with sorting by title, rating, or release date.
- **Profile**: Editable preferred name, date of birth, and a camera-taken profile picture.
- **Offline Support**: A network status banner and cached content when the device is offline.

## Tech Stack

- [Kotlin](https://kotlinlang.org) and [Jetpack Compose](https://developer.android.com/compose) with Material 3 for the interface.
- [Navigation Compose](https://developer.android.com/develop/ui/compose/navigation) for screen routing and transitions.
- [Room](https://developer.android.com/training/data-storage/room) for users and the movie cache, and [DataStore](https://developer.android.com/topic/libraries/architecture/datastore) for favorites.
- [Retrofit](https://square.github.io/retrofit/) with Gson for the TMDB API, and [Coil](https://coil-kt.github.io/coil/) for images.
- [CameraX](https://developer.android.com/media/camera/camerax) for profile pictures.
- [Gradle](https://gradle.org) with the Android Gradle Plugin for builds.

## Getting Started

### Prerequisites

- [Android Studio](https://developer.android.com/studio) with Android SDK Platform 36
- [JDK](https://adoptium.net) 17 or newer
- [Gradle](https://gradle.org/install/) 8.13 or newer, to generate the wrapper
- [Just](https://just.systems)
- [TMDB API Key](https://www.themoviedb.org/settings/api)
- An emulator or device running Android 14 or newer

### Setup

1. Add your TMDB API key to `local.properties` at the repository root. The build reads it into `BuildConfig.TMDB_API_KEY`.

   ```properties
   TMDB_API_KEY=<your key>
   ```

2. Generate the Gradle wrapper, which is not committed.

   ```sh
   gradle wrapper --gradle-version 8.13
   ```

3. Run `just setup` to resolve dependencies.

   ```sh
   just setup
   ```

4. Start an emulator or connect a device, then run `just start` to install and launch the debug build.

   ```sh
   just start
   ```

## Documentation

- [Agent Instructions](AGENTS.md)
- [Product Specifications](PRODUCT.md)
- [Design System](DESIGN.md)
- [Documentation Guidelines](docs/README.md)

## License

Licensed under the [MIT License](LICENSE).
