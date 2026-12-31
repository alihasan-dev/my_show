# Asteria

Asteria is a cross-platform Flutter app for discovering movies and TV shows. It uses The Movie Database (TMDB) for titles, cast, trailers, reviews, recommendations, and watch providers, with OMDb used for additional award data.

## Features

- Browse trending, now-playing, popular, and top-rated movies
- Discover TV shows and browse them by category
- Search across movies, TV shows, and people
- View detailed cast, crew, videos, reviews, seasons, production data, and recommendations
- Open movie and TV profiles with known-for credits
- Save favorites and watchlists locally
- Watch trailers through an in-app video player
- Responsive material and Cupertino-style interface

## Screenshots

<p align="center">
  <img src="screenshots/home_trending.png" alt="Trending movies" width="32%">
  <img src="screenshots/home_now_playing.png" alt="Now playing movies" width="32%">
  <img src="screenshots/movie_details.png" alt="Movie details" width="32%">
</p>

<p align="center">
  <img src="screenshots/search_results.png" alt="Search results" width="32%">
  <img src="screenshots/people_grid.png" alt="People grid" width="32%">
  <img src="screenshots/profile.png" alt="Person profile" width="32%">
</p>

## Tech Stack

- **Framework:** Flutter and Dart
- **State management:** Riverpod and Flutter Hooks
- **Routing:** GoRouter
- **Networking:** Dio
- **Local storage:** SharedPreferences
- **Media:** CachedNetworkImage and YouTube player
- **Monitoring:** Sentry
- **Analytics and hosting:** Firebase

## Prerequisites

- Flutter SDK with a compatible Dart SDK
- A [TMDB](https://www.themoviedb.org/settings/api) API bearer token
- An [OMDb](https://www.omdbapi.com/apikey.aspx) API key (for awards)
- Chrome for web development

## Environment Variables

Create a `.env` file in the project root:

```env
API_KEY=your_tmdb_api_bearer_token
OMDB_API_KEY=your_omdb_api_key
```

Both the `.env` file and the `OMDB_API_KEY` value are required for the corresponding features.

## Installation and Running

```bash
git clone https://github.com/alihasan-dev/my_show.git
cd my_show
flutter pub get
flutter run
```

To run the web app with the VS Code launch configuration, use **Run and Debug > Flutter (Web)**. The included configuration loads variables from `.env` with `--dart-define-from-file`.

You can also launch web mode manually:

```bash
flutter run -d chrome --web-port 8000 --dart-define-from-file=.env
```

## Testing

```bash
flutter test
flutter analyze
```

## Web Deployment

The repository includes Firebase Hosting configuration:

```bash
flutter build web
firebase deploy --only hosting
```

## Data Attribution

This product uses the TMDB API but is not endorsed or certified by TMDB.

