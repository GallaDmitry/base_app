# Base App

This Flutter project serves as a starting point for various applications. It includes essential features such as authentication, profile management, API handling, and more, making it easy to extend and customize for different projects.

## Key Features

### 1. **Authentication**
- Includes login, registration, and password reset screens.
- "Remember Me" functionality using _flutter_secure_storage_ to store credentials securely.
- Auto-login based on saved credentials.

### 2. **User Profile Management**
- Update profile information (name, email, profile picture).
- Change profile picture using _image_picker_ (from gallery or camera).
- Options to log out or delete the account.

### 3. **Settings Screen**
- Dark mode toggle.
- Language selector (English and Italian included).
- "About" section with app version and a link to the privacy policy.
- **Persistence**: User preferences are saved using the _sembast_ package.

### 4. **Localization**
- Built-in support for multiple languages.

### 5. **Dark Mode & Light Mode**
- Ready-to-use dark and light themes.

### 6. **API Call Handling**
- Automatic handling of loading, error, and success states for API calls using `GuardWidget` and `LoadingController`.

### 7. **Flavors Setup**
- Supports development, staging, and production flavors.
- Easily switch between environments with separate configurations.

### 8. **Icon & Splash Screen Generation**
- Replace icons in `assets/icons/android` and `assets/icons/common`, then run:
  ```bash
  dart run flutter_launcher_icons
  dart run flutter_native_splash:create

### 9. **Error Handling**
- Custom error widget (`ErrorWidget.builder`) for uncaught exceptions during widget builds.

### 10. **Firebase Integration**
- Pre-configured for Firebase Analytics and Crashlytics.
  
### 11. **Sentry Integration**
- Integrated with Sentry for error monitoring.

### 12. **State Management**
- The app is integrated with [Riverpod](https://pub.dev/packages/riverpod) for effective state management. This simplifies state handling across the app and encourages a clear separation of concerns.

### 13. **Routing**
- Routing is enhanced using [go_router](https://pub.dev/packages/go_router). This provides a robust and flexible way to manage navigation in the app, including support for nested routes and deep linking.

### 14. **Unit and Integration Testing**
- The project includes setup for unit and integration testing to ensure that new features and updates maintain app quality and stability.
  
### 15. **Future Improvements (TODO)**
- **Push Notifications**: Integration with Firebase Cloud Messaging (FCM) for push notifications.
- **Google Sign-In**: Setup for Google Sign-In to enable easy authentication.
- **Deep Linking**: Support for deep linking to navigate to specific screens within the app.
- **CI/CD**: Configuration for continuous integration and continuous deployment pipelines.
- **Performance Monitoring**: Firebase Performance Monitoring setup to track and optimize app performance.
- **Home Widgets**: Custom reusable widgets for the home screen.


---

## How to Customize

### Firebase Configuration
To connect the app with your Firebase project:
1. Install the FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure

### Sentry Setup
To enable Sentry for error monitoring:
1. Add your Sentry DSN to the environment variables (e.g., `SENTRY_DSN` in `.env.dev`, `.env.prod`, etc.).
2. If you have different DSNs for each environment (development, staging, production), ensure that these are correctly set in the respective environment files.

### API Endpoints
To integrate your backend services with the app, replace the default endpoints in the `_Endpoints_` class. This will allow the app to communicate with your custom backend for features such as authentication and user profile management.

### Customizing the UI
- **Colors and Themes**: Customize the dark and light modes by modifying the color schemes in the `lib/utils/theme/colors.dart` file.
- **Localization**: Add more languages by updating the translation files in the `lib/l10n` folder.
- **Icons and Splash Screens**: To update the app's icons and splash screens, replace the images in the `assets/icons/android` and `assets/icons/common` directories. Then run the following commands:
  ```bash
  dart run flutter_launcher_icons
  dart run flutter_native_splash:create

---
## Resources and Credits

The structure of the app is heavily influenced by the courses and tutorials by Andrea Bizzotto. For
a more in-depth explanation of the architecture, check out his articles:

- The riverpod architecture:
    - https://codewithandrea.com/articles/flutter-app-architecture-riverpod-introduction/

- How to use riverpod generator and classes:
    - https://codewithandrea.com/articles/flutter-riverpod-generator/
    - https://codewithandrea.com/articles/flutter-riverpod-async-notifier/

- App initialization:
    - https://codewithandrea.com/articles/robust-app-initialization-riverpod/

- Navigation with goRouter:
    - https://codewithandrea.com/articles/flutter-bottom-navigation-bar-nested-routes-gorouter/

- Pagination:
    - https://codewithandrea.com/articles/flutter-riverpod-pagination/

