# Rick and Morty Flutter App

A Flutter mobile application that displays characters from the Rick and Morty animated series using the public API. Users can browse characters, add them to favorites, and access data offline.

## Features

### Functional Features
- **Characters List**: Browse all Rick and Morty characters with infinite scroll pagination
- **Character Cards**: Display character image, name, status, species, location, and episode count
- **Favorites**: Add/remove characters from favorites with animated star icon
- **Favorites Screen**: View all favorite characters with sorting options (by name, status, species, or episodes)
- **Offline Support**: All downloaded data is cached locally for offline access
- **Dark Theme**: Toggle between light and dark themes

### Technical Features
- **State Management**: Provider (ChangeNotifier)
- **Local Database**: Hive (for favorites and caching)
- **Networking**: HTTP package with REST API
- **Image Caching**: Cached Network Image

## Screenshots

The app features:
- A grid view of character cards with status indicators
- Animated favorite star buttons
- Bottom navigation for switching between Characters and Favorites screens
- Theme toggle button in the app bar
- Sorting options in the Favorites screen

## Build and Run Instructions

### Prerequisites
- Flutter SDK (version 3.9.2 or higher)
- Dart SDK (version 3.0.0 or higher)
- iOS Simulator / Android Emulator or physical device

### Steps

1. Clone the repository:
```bash
git clone <repository-url>
cd rick_and_morty_app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

### Build for Release

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

## Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| http | ^1.2.0 | REST API networking |
| hive | ^2.2.3 | Local NoSQL database |
| hive_flutter | ^1.1.0 | Hive Flutter integration |
| provider | ^6.1.1 | State management |
| cached_network_image | ^3.3.0 | Image caching |

### Dev Dependencies
| Package | Version | Purpose |
|---------|---------|---------|
| hive_generator | ^2.0.1 | Hive type adapter generation |
| build_runner | ^2.4.7 | Code generation |

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/
│   ├── character.dart           # Character model with Hive adapter
│   └── character.g.dart         # Generated Hive adapter
├── providers/
│   ├── character_provider.dart  # Characters & favorites state
│   └── theme_provider.dart      # Theme state management
├── screens/
│   ├── home_screen.dart         # Main screen with bottom navigation
│   ├── characters_screen.dart   # Characters list with pagination
│   └── favorites_screen.dart    # Favorites list with sorting
├── services/
│   ├── api_service.dart         # API calls & caching
│   └── favorites_service.dart   # Favorites database operations
└── widgets/
    └── character_card.dart      # Reusable character card widget
```

## API

This app uses the [Rick and Morty API](https://rickandmortyapi.com/documentation/).

## Flutter Version

```
Flutter 3.9.2 (or compatible version)
Dart 3.0.0+
```

## License

This project is for educational/assessment purposes.
