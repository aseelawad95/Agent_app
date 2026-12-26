# Agent App

A Flutter app for real estate agents to browse, search and publish property listings.

## Features

- Authentication with code verification
- Property list with keyword search and filters
- Property details with image gallery and map
- Favorites
- Create a property listing with multiple images
- View and edit user profile
- Responsive UI using a custom `BuildContext` extension

## Tech Stack

- Flutter & Dart
- State management: Cubit (flutter_bloc)
- Dependency injection: service locator
- Error handling: `Either` (dartz)
- Maps: google_maps_flutter
- Testing: flutter_test, bloc_test, mocktail

## Architecture

Feature-first structure following Clean Architecture:

```
lib/
├── common/        # shared widgets
├── core/          # constants, helpers, extensions
└── features/
    └── property/
        ├── data/          # models, API services, repositories
        ├── domain/        # entities, use cases
        └── presentation/  # cubits, pages, widgets
```

## Getting Started

```bash
git clone <repository-url>
cd agent_app
flutter pub get
flutter run
```

Before running, set your API base URL and Google Maps API key.

## Tests

```bash
flutter test
```

Unit tests cover the favorites, edit user and property cubits.

## Screenshots

| Home | Details | Create Post |
|------|---------|-------------|
| <img src="screenshots/home.png" width="200"> | <img src="screenshots/details.png" width="200"> | <img src="screenshots/create.png" width="200"> |