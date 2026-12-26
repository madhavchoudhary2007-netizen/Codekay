# Codekay

A coding challenge app built with Flutter and Firebase. Users sign in with email and password and see a coding question stored in Firestore.

## Features

- Email/password sign-up, login and sign-out with Firebase Auth
- Coding question read from Firestore, updating in real time
- Difficulty labels (Easy, Medium, Hard)
- Answer input field
- Material Design 3 interface

### Current limitations

- Submitted answers are **not saved**. The app shows a confirmation and clears the field.
- There is no daily rotation. The app shows the first document in the `questions` collection.

## Platform Support

| Platform | Status |
|----------|--------|
| Android | Configured |
| iOS, macOS, Web, Windows | Project files exist, but Firebase is not configured for them |
| Linux | Not supported by the Firebase Auth and Firestore plugins |

## Getting Started

### Prerequisites

- Flutter 3.38 (tested with 3.38.5; newer releases require a newer Gradle version than this project uses)
- Android Studio or the Android SDK
- A Firebase project with Email/Password authentication and Firestore enabled

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/madhavchoudhary2007-netizen/Codekay.git
   cd Codekay
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Configure Firebase:
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com)
   - Enable Authentication (Email/Password provider)
   - Create a Firestore database
   - Register an Android app with the package name `com.gdg.daily_coding_app`
   - Replace `android/app/google-services.json` with your project's file
   - Update the values in `lib/config/firebase_config.dart`

4. Run the application:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── config/              # Configuration files
│   └── firebase_config.dart
├── models/              # Data models
│   └── coding_question.dart
├── screens/             # Application screens
│   ├── auth_wrapper.dart
│   ├── home_screen.dart
│   └── login_screen.dart
├── services/            # Business logic and API services
│   ├── auth_service.dart
│   └── question_service.dart
├── utils/               # Utility functions and helpers
│   └── theme_helper.dart
├── widgets/             # Reusable UI components
│   ├── answer_input.dart
│   ├── empty_questions_view.dart
│   └── question_card.dart
└── main.dart           # Application entry point
```

## Firebase Setup

### Firestore Database Structure

Create a `questions` collection in Firestore with documents containing:

```json
{
  "title": "Two Sum",
  "description": "Given an array of integers, return indices of the two numbers that add up to a specific target.",
  "difficulty": "easy"
}
```

**Field Descriptions:**
- `title` (string): The question title
- `description` (string): Detailed problem description
- `difficulty` (string): One of "easy", "medium", or "hard"

### Security Rules

Configure Firestore security rules to protect your data:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /questions/{questionId} {
      allow read: if request.auth != null;
      allow write: if false; // Only admins can write via console
    }
  }
}
```

## Building

```bash
flutter build apk --release
```

Release builds are currently signed with debug keys. Configure your own signing key before publishing.

## Testing

Run the test suite:

```bash
flutter test
```

## Dependencies

### Core Dependencies
- `flutter` - UI framework
- `firebase_core` - Firebase initialization
- `firebase_auth` - User authentication
- `cloud_firestore` - Cloud database

## Contributing

Contributions are welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) for the code of conduct and the process for submitting pull requests.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for a list of changes and version history.

## Support

For issues, questions, or suggestions, please open an issue on the GitHub repository.

## Acknowledgments

- Built with [Flutter](https://flutter.dev)
- Backend powered by [Firebase](https://firebase.google.com)
- Icons from [Material Design Icons](https://material.io/resources/icons)
