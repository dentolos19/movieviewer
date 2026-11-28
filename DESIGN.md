# Design System

## Framework

- The interface is built entirely with Jetpack Compose and Material 3 in a single activity, [`MainActivity.kt`](app/src/main/java/com/it2161/s231292a/movieviewer/MainActivity.kt), with edge-to-edge drawing.
- Screens live in [`ui/`](app/src/main/java/com/it2161/s231292a/movieviewer/ui/), each backed by a view model in [`ui/models/`](app/src/main/java/com/it2161/s231292a/movieviewer/ui/models/) and a UI state class in [`ui/states/`](app/src/main/java/com/it2161/s231292a/movieviewer/ui/states/).
- Navigation Compose routes between screens with 300 ms fade and horizontal slide transitions, defined in [`Navigation.kt`](app/src/main/java/com/it2161/s231292a/movieviewer/Navigation.kt).
- Material Icons Extended provides the icons, and Coil loads TMDB posters and backdrops with a shared placeholder image.

## Theming

- [`Theme.kt`](app/src/main/java/com/it2161/s231292a/movieviewer/ui/theme/Theme.kt) defines a Netflix-inspired dark scheme and a light scheme, chosen from the system setting. Dynamic color is off.
- The XML theme `Theme.MovieViewer` only sets a no-action-bar parent; all styling happens in Compose.

## Colors

Defined in [`Color.kt`](app/src/main/java/com/it2161/s231292a/movieviewer/ui/theme/Color.kt).

| Token | Value | Use |
| --- | --- | --- |
| `NetflixBlue` | `#0071EB` | Dark primary, light secondary |
| `NetflixBlueDark` | `#005BBB` | Light primary |
| `NetflixBlueLight` | `#1E90FF` | Dark secondary, light primary container |
| `NetflixBlueMuted` | `#4A90D9` | Tertiary |
| `NetflixBlack` | `#000000` | Dark background |
| `NetflixDarkGray` | `#141414` | Dark surface |
| `NetflixMediumGray` | `#1F1F1F` | Dark surface variant |
| `NetflixLightGray` | `#2D2D2D` | Dark outline and tertiary container |
| `NetflixTextGray` | `#B3B3B3` | Dark secondary text |
| `NetflixGold` | `#E6B800` | Defined but unused |
| `NetflixRed` | `#E50914` | Error |

## Typography

- [`Type.kt`](app/src/main/java/com/it2161/s231292a/movieviewer/ui/theme/Type.kt) uses the system default font family for every Material 3 text style, with bold or semibold display, headline, and title styles.

## Layout

- The home screen is a `Scaffold` with a centered top app bar, a search action, a menu for the profile and favorites, and a bottom `NavigationBar` for the four movie categories.
- Lists are `LazyColumn`s of horizontal movie cards with pull-to-refresh on the home and favorites screens.
- The detail screen layers the poster over a full-width backdrop, followed by genre chips, the overview, and labeled information rows.

## Components

Shared components live in [`ui/components/`](app/src/main/java/com/it2161/s231292a/movieviewer/ui/components/).

- **Cards**: `MovieCard`, `FavoriteMovieCard`, and `SkeletonMovieCard`, with 16 dp card corners and 12 dp poster corners.
- **States**: `LoadingIndicator`, `EmptyState`, `ErrorState`, `OfflineState`, and `NoResultsState` in `DisplayStates.kt`, plus `NetworkStatusBanner` for connection changes.
- **Inputs**: `TextInput`, `PasswordInput`, `DatePickerInput`, `BooleanInput`, and `ErrorText` for forms.
- **Header and Camera**: `AppHeader` for the top app bar, and `CameraCaptureDialog` for profile pictures.

## Assets

- The launcher icon is a popcorn and film reel illustration on a white adaptive background. The same artwork appears on the login screen as [`icon.png`](app/src/main/res/drawable/icon.png).
- Missing posters and backdrops fall back to [`placeholder.png`](app/src/main/res/drawable/placeholder.png).
