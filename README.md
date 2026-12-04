# User Management App

A Flutter application for viewing, searching, and adding users using the JSONPlaceholder REST API.

## Features

- **User List Screen**: Displays users fetched from `GET /users` with initials avatars, names, and emails, real-time search by name or email, pull-to-refresh, and loading, error, and empty states.
- **User Details Screen**: Displays the selected user's name, email, phone number, website, and formatted address.
- **Add User Screen**: Provides a validated form (name, email, phone number) that submits a `POST /users` request, prepends the new user to the list with a `New` badge, and displays a confirmation snackbar.

> Note: JSONPlaceholder is a mock API. `POST /users` returns a simulated response without persisting on the server, so newly added users are kept in local app state.

## Project Structure

```text
lib/
├── models/       # UserModel and UserAddress JSON models
├── providers/    # UserProvider (ChangeNotifier state management)
├── screens/      # UserListScreen, UserDetailsScreen, AddUserScreen
├── services/     # UserApiService using http package
├── theme/        # AppColors and AppTextStyles
├── utils/        # Form validators
├── widgets/      # Reusable UI components
└── main.dart     # Application entry point
```

## Requirements

- **Flutter SDK**: `>=3.44.6` (stable)
- **Dart SDK**: `^3.12.2`

## Packages Used

- `provider` (`^6.1.5+1`)
- `http` (`^1.6.0`)

## How to Run

1. Install dependencies:
   ```bash
   flutter pub get
   ```
2. Run the app:
   ```bash
   flutter run
   ```
3. Run static analysis and tests:
   ```bash
   flutter analyze
   flutter test
   ```
