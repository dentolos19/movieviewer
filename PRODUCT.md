# Product Specifications

## Purpose

Movie Viewer lets people browse and keep track of movies from [The Movie Database (TMDB)](https://www.themoviedb.org) on an Android phone. It was built as coursework for a Nanyang Polytechnic module (IT2161) and is archived.

## Users

- **Movie Browsers**: People who want to see what is popular, top rated, in theaters, or coming soon, look up a title, and save movies to watch later. Each user has a local account on the device.

## Core Features

### Accounts

- Registration asks for a user ID, password, preferred name, date of birth, and an optional profile picture taken with the camera.
- Login checks the credentials against the local Room database, and the session is remembered until the user logs out.
- The profile screen shows the account details and lets the user edit the preferred name, date of birth, and profile picture.

### Browsing

- The home screen has a bottom navigation bar for the Popular, Top Rated, Now Playing, and Upcoming TMDB lists.
- Lists load more pages as the user scrolls, support pull-to-refresh, and show skeleton cards while loading.
- Movie cards show the poster, title, rating, and a favorite indicator.

### Search

- Search queries TMDB by title, excluding adult results, and requires an internet connection.

### Movie Details and Reviews

- The detail screen shows the backdrop, poster, tagline, rating, genres, overview, release date, original language, runtime, vote count, revenue, and adult flag.
- Users can add or remove the movie from favorites and open its TMDB reviews.

### Favorites

- Favorites are stored per device in DataStore and listed with their saved details.
- The list can be sorted by title, rating, or release date, in either direction, and removing a favorite asks for confirmation.

### Offline Support

- Movie lists, details, and reviews are cached in Room and shown when the device is offline.
- A banner shows when the connection is lost and when it returns.

## Scope

### In Scope

- A single Android app for Android 14 or newer, using the TMDB v3 API with an API key built into the app.
- Accounts, favorites, and cached data stored only on the device.

### Out of Scope

- Server-side accounts, syncing favorites across devices, or TMDB account sign-in.
- Rating movies, writing reviews, watchlists on TMDB, or trailers.
- Release builds, store distribution, and automated tests, which were removed from the project.
