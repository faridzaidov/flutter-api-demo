# api_demo_flutter

A Flutter portfolio demo app that fetches posts from the [JSONPlaceholder](https://jsonplaceholder.typicode.com) public API and displays them in a polished Material 3 list view.

## What it does

- Fetches 100 posts from `https://jsonplaceholder.typicode.com/posts` on launch
- Displays them as styled cards (post number badge, title, body excerpt, user id)
- Supports pull-to-reload via the AppBar refresh button
- Handles all three async states cleanly: Loading → Success → Error
- Adapts to light and dark mode automatically

## Architecture

```
lib/
├── main.dart                 # App entry point, MaterialApp + theme config
├── models/
│   └── post.dart             # Post data class with fromJson factory
├── services/
│   └── post_service.dart     # HTTP layer — fetchPosts() returns Future<List<Post>>
└── screens/
    └── posts_screen.dart     # StatefulWidget UI with FutureBuilder
```

**Model (`post.dart`)** — a plain Dart class with `id`, `userId`, `title`, and `body` fields. The `Post.fromJson` factory handles deserialization.

**Service (`post_service.dart`)** — uses Dart's built-in `HttpClient` (no third-party HTTP packages needed). Throws typed exceptions for network errors, HTTP errors, and malformed JSON so the UI can surface a useful message.

**Screen (`posts_screen.dart`)** — a `StatefulWidget` that stores a `Future<List<Post>>` and rebuilds on retry. A `FutureBuilder` drives the three UI states. `_PostCard` is extracted as a private widget for readability.

## Three state handling

| State   | Trigger | UI |
|---------|---------|-----|
| **Loading** | `ConnectionState.waiting` | Centered `CircularProgressIndicator` + label |
| **Success** | `snapshot.hasData` | `ListView.separated` of `_PostCard` widgets |
| **Error** | `snapshot.hasError` | Error icon, human-readable message, `FilledButton` Retry |

Tapping **Retry** (or the AppBar refresh icon) calls `setState` to replace `_postsFuture` with a fresh `Future`, which triggers `FutureBuilder` to rebuild in the Loading state.

## How to run

**Prerequisites:** Flutter SDK ≥ 3.10, Android SDK or Xcode (for iOS).

```bash
# Clone and install dependencies
git clone <repo-url>
cd api_demo_flutter
flutter pub get

# Run on a connected device / emulator
flutter run

# Or build a debug APK
flutter build apk --debug

# Static analysis
flutter analyze
```

## Tech stack

- Flutter 3.x · Dart 3.x
- Material 3 (`useMaterial3: true`)
- No external packages beyond the Flutter SDK
