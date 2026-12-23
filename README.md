# KITABI — Flutter Library App

A Flutter library-book discovery and borrowing frontend built with **GetX** and a feature-oriented folder structure.

## Included screens
- Home, categories, search, book details
- Authors list and author details
- Favorites and cart (empty and populated states)
- Confirm order, order details, active borrowings
- Notifications (empty and due-soon states)
- Profile, account, address, sign in, sign up, congratulations

## Architecture
- `views/`: screens and screen-local UI
- `widgets/`: reusable UI components
- `controllers/`: GetX state and presentation orchestration
- `services/`: repository/service contract and mock implementation
- `models/`: typed application models
- `bindings/`: dependency registration per application/page scope
- `core/`: routes, theme, shared utilities
- `mock_data/`: deterministic sample content

`LibraryService` is the data boundary. Replace `MockLibraryService` with an API-backed implementation and register it in `AppBinding` when a backend is available.

## Main user flow
1. Browse or search for a book.
2. Open book details and add it to the cart.
3. Choose a return date from the cart.
4. Review the address and order summary.
5. Confirm the order; cart items move into the active borrowing list.
6. Review borrowing details and due-date notifications.

## Run locally
Requires a Flutter SDK compatible with the Dart constraint in `pubspec.yaml`.

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## Important integration boundary
This repository is a frontend demonstration and currently uses local mock data. Sign-in/sign-up, account persistence, payment processing, remote borrowing transactions, and server-side notification scheduling are not connected to a backend. The screens and local interactions are implemented, but those production services require API credentials/contracts and a backend.
