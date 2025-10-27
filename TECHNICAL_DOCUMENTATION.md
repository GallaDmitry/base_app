# Technical Documentation - Base App

## Table of Contents
1. [Architecture Overview](#architecture-overview)
2. [Project Structure](#project-structure)
3. [State Management](#state-management)
4. [Navigation & Routing](#navigation--routing)
5. [API & Network Layer](#api--network-layer)
6. [Authentication System](#authentication-system)
7. [Data Persistence](#data-persistence)
8. [Error Handling & Monitoring](#error-handling--monitoring)
9. [Theming & Localization](#theming--localization)
10. [Testing Strategy](#testing-strategy)
11. [Build Flavors](#build-flavors)
12. [Dependencies](#dependencies)
13. [Code Generation](#code-generation)

---

## Architecture Overview

This Flutter application follows a **feature-first architecture** with **clean architecture principles**, heavily influenced by Andrea Bizzotto's Flutter app architecture patterns. The architecture emphasizes:

- **Separation of concerns** through distinct layers
- **Dependency injection** via Riverpod providers
- **Immutability** and reactive programming
- **Testability** through repository pattern and provider overrides

### Architectural Layers

```
┌─────────────────────────────────────────┐
│         Presentation Layer              │
│  (UI Widgets, Controllers/Notifiers)    │
├─────────────────────────────────────────┤
│         Application Layer               │
│      (Business Logic Services)          │
├─────────────────────────────────────────┤
│          Repository Layer               │
│    (Data Access & API Clients)          │
├─────────────────────────────────────────┤
│          Data Sources                   │
│  (API, Local DB, Secure Storage)        │
└─────────────────────────────────────────┘
```

### Design Patterns

1. **Repository Pattern**: Abstracts data sources (API, local storage)
2. **Provider Pattern**: Dependency injection and state management via Riverpod
3. **Facade Pattern**: Analytics and monitoring services
4. **Interceptor Pattern**: HTTP request/response handling
5. **Observer Pattern**: Navigation and analytics tracking

---

## Project Structure

```
lib/
├── api/                      # Network layer
│   ├── dio_provider.dart     # Dio instance configuration
│   ├── endpoints.dart        # API endpoint constants
│   ├── extension.dart        # API extensions
│   └── interceptors/         # HTTP interceptors
│       ├── loading_state_interceptor.dart
│       ├── logger_dio_interceptor.dart
│       └── token_interceptor.dart
│
├── env/                      # Environment configuration
│   ├── env.dart             # Environment variables
│   └── flavor.dart          # Build flavor configuration
│
├── exceptions/              # Custom exceptions
│   ├── api_exception.dart   # API-related exceptions
│   └── error_logger.dart    # Centralized error logging
│
├── features/                # Feature modules (feature-first)
│   ├── app_screen.dart      # Main app scaffold
│   ├── home/               # Home feature
│   └── shared_features/    # Shared features across app
│       ├── auth/           # Authentication feature
│       │   ├── application/
│       │   ├── presentation/
│       │   │   ├── controller/
│       │   │   └── ui/
│       │   └── repository/
│       └── user_profile/   # User profile feature
│           ├── presentation/
│           │   ├── controller/
│           │   └── ui/
│           └── repository/
│
├── l10n/                    # Localization files
│
├── routing/                 # Navigation
│   ├── app_router.dart      # GoRouter configuration
│   └── go_router_refresh_stream.dart
│
├── shared_models/          # Domain models
│
├── shared_repository/      # Shared data access
│   ├── base_repository.dart
│   ├── local_storage_repository.dart
│   ├── secure_storage_repository.dart
│   └── local_db/           # Drift database
│
├── shared_widgets/         # Reusable UI components
│
├── utils/                  # Utilities
│   ├── constants.dart
│   ├── validators.dart
│   ├── extensions/
│   ├── helpers/
│   ├── monitoring/        # Analytics & monitoring
│   └── theme/             # Theme configuration
│
├── firebase_options*.dart  # Firebase configuration
└── main.dart              # App entry point
```

---

## State Management

### Riverpod Architecture

The app uses **Riverpod** as its state management solution, specifically leveraging:

- **`riverpod_annotation`**: Code generation for providers
- **`riverpod_generator`**: Automatic provider generation
- **`AsyncNotifier`**: For async state management
- **`StateNotifier`**: For synchronous state

#### Provider Types Used

1. **Provider**: Immutable dependency injection
```dart
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio();
  dio.interceptors.add(TokenInterceptor(ref));
  dio.interceptors.add(LoadingStateInterceptor(ref));
  return dio;
});
```

2. **StateProvider**: Simple mutable state
```dart
final tokenProvider = StateProvider<String?>((ref) => null);
```

3. **AsyncNotifierProvider**: Complex async state with loading/error handling
```dart
final loadingControllerProvider = AsyncNotifierProvider<LoadingController, dynamic>(
  LoadingController.new,
);
```

4. **FutureProvider**: One-time async initialization
```dart
final localStorageRepositoryProvider = 
    FutureProvider((ref) => LocalStorageRepository.makeDefault());
```

#### Code Generation

Run the following command to generate provider code:
```bash
dart run build_runner watch -d
```

---

## Navigation & Routing

### GoRouter Implementation

The app uses **go_router** for declarative routing with:

- **Nested navigation** via `StatefulShellRoute`
- **Deep linking** support
- **Authentication-based redirects**
- **Type-safe route names** using enums

#### Route Structure

```dart
enum RoutesName {
  login, register, forgotPassword,
  home, profile, userInfo, settings, changePwd
}
```

#### Navigation Shells

Two navigation shells for bottom tab navigation:
1. **Home Shell** (`_shellNavigatorHomeKey`)
2. **Profile Shell** (`_shellNavigatorProfileKey`)

#### Authentication Guard

```dart
redirect: (context, state) {
  if (loggedUser != null) {
    if (state.uri.path == '/login') return '/home';
    if (loggedUser.isGuest && state.uri.path.startsWith('/profile')) {
      return '/profile/settings';
    }
  } else {
    if (state.uri.path.startsWith('/home')) return '/login';
  }
  return null;
}
```

#### Navigation Observers

- **SentryNavigatorObserver**: Tracks navigation for error context
- **LoggerNavigatorObserver**: Analytics tracking for screen views

---

## API & Network Layer

### Dio Configuration

The network layer uses **Dio** with custom interceptors for:

1. **Token Management** (`TokenInterceptor`)
   - Automatically adds Bearer token to requests
   - Manages request headers (Content-Type, Accept)

2. **Loading State** (`LoadingStateInterceptor`)
   - Centralized loading state management
   - Automatic error state handling
   - Integrates with `GuardWidget` for UI feedback

3. **Logging** (`LoggerDioInterceptor`)
   - Debug-only request/response logging
   - Helps with API debugging

### API Repository Pattern

Base repository provides common functionality:

```dart
class BaseApiRepository {
  final Dio api;
  
  bool isSuccessful(Response? response) {
    return response?.data['success'] ?? false;
  }
  
  String newId(Response? response, String idJson, String idName) {
    // Extract ID from response
  }
}
```

Feature-specific repositories extend base:

```dart
class AuthRepository extends BaseApiRepository {
  AuthRepository(super.api);
  
  Future<AppUser?> login({...}) async {
    final response = await api.post(Endpoints.login, data: {...});
    return _userFromResponse(response);
  }
}
```

### Endpoints Management

Centralized endpoint configuration:

```dart
class Endpoints {
  static const String baseUrl = localHost;
  static const String login = '$baseUrl/api/login';
  static const String register = '$baseUrl/api/register';
  // ... more endpoints
}
```

### Error Handling

Custom sealed class hierarchy for API errors:

```dart
sealed class ApiException implements Exception {
  final String message;
  final int? code;
  
  factory ApiException.fromDioError(DioException error) {
    switch (error.response?.statusCode) {
      case 404: return NotFoundException();
      case 401: return UnauthorizedException();
      case 403: return ForbiddenException();
      default: return ConnectionException();
    }
  }
}
```

---

## Authentication System

### Authentication Flow

1. **Login/Register**: User credentials are hashed using bcrypt
2. **Token Storage**: Access tokens stored in secure storage
3. **Auto-login**: On app start, attempts login with stored token
4. **Session Management**: Token automatically added to API requests
5. **Logout**: Clears token and user state

### Security Features

- **Password Hashing**: Using bcrypt before transmission
```dart
final hashedPassword = getHash(password);
```

- **Secure Storage**: Credentials stored using `flutter_secure_storage`
```dart
class SecureStorageRepository {
  static const String rememberMeTokenKey = 'token';
  static const String emailKey = 'email';
  static const String passwordKey = 'password';
}
```

- **Remember Me**: Optional persistent authentication

### User State Management

Managed through `userControllerProvider`:
- Tracks current authenticated user
- Handles guest mode
- Triggers navigation redirects
- Integrates with analytics

---

## Data Persistence

### Three-Tier Storage Strategy

1. **Secure Storage** (flutter_secure_storage)
   - **Use**: Sensitive data (tokens, credentials)
   - **Encryption**: Native platform encryption
   - **Access**: Key-value pairs

2. **Local Storage** (Sembast)
   - **Use**: App settings, preferences
   - **Type**: NoSQL document database
   - **Persistence**: JSON-based storage
   ```dart
   class LocalStorageRepository {
     final Database db;
     Future<void> saveWithKey(String key, dynamic value);
     Future<dynamic> getWithKey(String key);
   }
   ```

3. **Relational Database** (Drift)
   - **Use**: Structured data, complex queries
   - **Type**: SQLite with type-safe queries
   - **Features**: Reactive streams, migrations

### Settings Persistence

User preferences (theme, language) saved via Sembast:

```dart
static const String settingsKey = 'settings_key';
await localStorageRepository.saveWithKey(settingsKey, settingsData);
```

---

## Error Handling & Monitoring

### Multi-Level Error Handling

#### 1. Global Error Handlers

Registered in `main.dart`:

```dart
void registerErrorHandlers(ErrorLogger errorLogger) {
  // Flutter framework errors
  FlutterError.onError = (FlutterErrorDetails details) {
    errorLogger.logException(details.exception, details.stack, 'FlutterError');
  };
  
  // Platform errors
  PlatformDispatcher.instance.onError = (error, stackTrace) {
    errorLogger.logException(error, stackTrace, 'PlatformDispatcher');
    return true;
  };
  
  // Widget build errors
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return CustomErrorWidget(details);
  };
}
```

#### 2. API Error Handling

Automatic error handling via `LoadingStateInterceptor`:
- Converts HTTP errors to `ApiException`
- Updates loading state
- Triggers UI error display via `GuardWidget`

#### 3. UI Error Display

`GuardWidget` provides automatic error dialogs:

```dart
ref.listen(loadingControllerProvider, (_, next) {
  if (next is AsyncLoading) {
    progress.showWithText('Attendi...');
  } else if (next is AsyncError) {
    progress.dismiss();
    showErrorDialog(context, error: next.error.toString());
  }
});
```

### Monitoring & Analytics

#### Sentry Integration

- **Error Tracking**: All uncaught exceptions
- **Environment Filtering**: Only release mode errors
- **Breadcrumbs**: Navigation tracking
- **Custom Filtering**: Exclude specific error types

```dart
await SentryFlutter.init((options) {
  options.dsn = Env.sentryDsn;
  options.environment = getFlavor().name;
  options.beforeSend = (event, hint) {
    if (!kReleaseMode) return null;
    if (exception is ConnectionException) return null;
    return event;
  };
});
```

#### Firebase Analytics & Crashlytics

- **Screen Tracking**: Automatic via navigator observers
- **User Identification**: Linked to authenticated users
- **Custom Events**: Via `AnalyticsFacade`

#### Analytics Facade Pattern

Unified interface for multiple analytics providers:

```dart
class AnalyticsFacade implements AnalyticsClient {
  final List<AnalyticsClient> clients;
  
  Future<void> trackScreenView(String routeName, String action) =>
    _dispatch((c) => c.trackScreenView(routeName, action));
    
  Future<void> identifyUser(String userId) =>
    _dispatch((c) => c.identifyUser(userId));
}
```

Supports:
- Firebase Analytics
- Mixpanel (commented out, ready to use)
- Logger (debug mode only)

#### Error Logger

Centralized error logging service:

```dart
class ErrorLogger {
  FutureOr<void> logException(
    Object exception,
    StackTrace? stackTrace,
    String? name,
  ) async {
    await Sentry.captureException(exception, stackTrace: stackTrace);
    log(exception.toString(), name: name, error: exception, stackTrace: stackTrace);
  }
}
```

---

## Theming & Localization

### Theme System

#### Color Palette

Centralized color management in `utils/theme/colors.dart`:

```dart
class AppColors {
  // Material colors for primary/secondary
  static MaterialColor primaryLight;
  static MaterialColor primaryDark;
  
  // Semantic colors
  static Color backgroundLight;
  static Color backgroundDark;
  static Color textNormalLight;
  static Color textNormalDark;
  
  // Container colors
  static Color primaryContainerLight;
  static Color secondaryContainerLight;
  static Color tertiaryContainerLight;
}
```

#### Theme Configuration

Two complete themes defined:
- `light_theme.dart`: Light mode configuration
- `dark_theme.dart`: Dark mode configuration

Applied via:
```dart
MaterialApp(
  theme: lightTheme,
  darkTheme: darkTheme,
  themeMode: userPreferredMode,
)
```

### Localization

#### Setup

Using Flutter's built-in localization:

```yaml
# l10n.yaml
arb-dir: lib/l10n
template-arb-file: app_en.arb
output-localization-file: app_localizations.dart
```

#### Supported Languages

- English (default)
- Italian

#### Usage

```dart
// In widgets
Text(AppLocalizations.of(context)!.loginButton)

// Via extension
context.localizations.loginButton
```

#### Adding Translations

1. Add keys to `lib/l10n/app_en.arb`
2. Add translations to `lib/l10n/app_it.arb`
3. Run: `flutter gen-l10n`

---

## Testing Strategy

### Testing Levels

#### 1. Unit Tests
Located in `test/` directory
- **Repository tests**: Mock API responses
- **Provider tests**: Use `ProviderContainer`
- **Model tests**: Serialization/deserialization

Example structure:
```dart
// test/features/auth/auth_repository_test.dart
void main() {
  late MockDio mockDio;
  late AuthRepository repository;
  
  setUp(() {
    mockDio = MockDio();
    repository = AuthRepository(mockDio);
  });
  
  test('login returns user on success', () async {
    // Test implementation
  });
}
```

#### 2. Integration Tests
Located in `integration_test/` directory

Example: `login_flow_test.dart`
- Tests complete user flows
- Runs on real devices/simulators
- Tests navigation and state changes

#### 3. Widget Tests
- Test individual widgets in isolation
- Mock dependencies using Riverpod overrides

### Test Helpers

- **`base_robot.dart`**: Robot pattern for test organization
- **`fake_data.dart`**: Test data generators
- **`mocks.dart`**: Mocktail-generated mocks

### Running Tests

```bash
# Unit & Widget tests
flutter test

# Integration tests
flutter test integration_test

# Coverage report
flutter test --coverage
```

---

## Build Flavors

### Flavor Configuration

Three environments configured via `flutter_flavorizr`:

1. **dev** (Development)
   - Bundle ID: `it.billyscontrino.baseApp.dev`
   - App Name: "BaseApp Dev"
   - Separate icon/splash

2. **stg** (Staging)
   - Bundle ID: `it.billyscontrino.baseApp.stg`
   - App Name: "BaseApp Stg"
   - Separate icon/splash

3. **prod** (Production)
   - Bundle ID: `it.billyscontrino.baseApp`
   - App Name: "BaseApp"
   - Production icon/splash

### Running Flavors

```bash
# Development
flutter run --flavor dev --dart-define=SENTRY_DSN=your_dev_dsn

# Staging
flutter run --flavor stg --dart-define=SENTRY_DSN=your_stg_dsn

# Production
flutter run --flavor prod --dart-define=SENTRY_DSN=your_prod_dsn
```

### Environment Variables

Passed via `--dart-define`:

```dart
class Env {
  static String get sentryDsn => 
    const String.fromEnvironment('SENTRY_DSN');
  static String get appStoreId => 
    const String.fromEnvironment('APP_STORE_ID');
  static String get mixpanelProjectToken => 
    const String.fromEnvironment('MIXPANEL_PROJECT_TOKEN');
}
```

### Flavor Detection

```dart
enum Flavor { dev, stg, prod }

Flavor getFlavor() {
  if (kIsWeb && kReleaseMode) return Flavor.prod;
  return switch (appFlavor) {
    'prod' => Flavor.prod,
    'stg' => Flavor.stg,
    'dev' => Flavor.dev,
    null => Flavor.dev,
    _ => throw UnsupportedError('Invalid flavor: $appFlavor'),
  };
}
```

---

## Dependencies

### Core Dependencies

#### State Management
- **flutter_riverpod** (2.6.1): State management
- **riverpod_annotation** (2.6.1): Provider annotations
- **riverpod_generator** (2.6.3): Code generation

#### Navigation
- **go_router** (16.3.0): Declarative routing

#### Network
- **dio** (5.9.0): HTTP client
- **cached_network_image** (3.4.1): Image caching

#### Storage
- **sembast** (3.8.5+1): NoSQL database
- **drift** (2.26.1): SQL database
- **flutter_secure_storage** (9.2.4): Secure key-value storage
- **path_provider** (2.1.5): File system paths

#### UI Components
- **shimmer** (3.0.0): Loading placeholders
- **flutter_progress_hud** (2.0.2): Loading indicators
- **flutter_svg** (2.2.1): SVG support

#### Firebase
- **firebase_core** (4.2.0): Firebase initialization
- **firebase_analytics** (12.0.3): Analytics
- **firebase_crashlytics** (5.0.3): Crash reporting

#### Monitoring
- **sentry_flutter** (9.7.0): Error tracking
- **mixpanel_flutter** (2.4.4): Analytics (optional)

#### Localization
- **intl** (0.20.2): Internationalization
- **flutter_localizations**: Built-in localization support

#### Utilities
- **package_info_plus** (9.0.0): App version info
- **url_launcher** (6.3.2): Open URLs
- **share_plus** (12.0.1): Share functionality
- **image_picker** (1.2.0): Image selection
- **in_app_review** (2.0.11): App reviews
- **bcrypt** (1.1.3): Password hashing
- **equatable** (2.0.7): Value equality

### Dev Dependencies

- **build_runner** (2.5.4): Code generation
- **mocktail** (1.0.4): Mocking for tests
- **flutter_launcher_icons** (0.14.4): Icon generation
- **flutter_native_splash** (2.4.7): Splash screen generation
- **flutter_flavorizr** (2.4.1): Flavor management
- **riverpod_lint** (2.6.3): Linting rules
- **custom_lint** (0.7.0): Custom linting
- **flutter_lints** (6.0.0): Flutter linting

---

## Code Generation

### Build Runner

The project uses code generation for:

1. **Riverpod Providers**
   - Generates `.g.dart` files for annotated providers
   - Creates type-safe provider references

2. **JSON Serialization**
   - Model to/from JSON conversion
   - Type-safe serialization

3. **Drift Database**
   - SQL table classes
   - Type-safe query builders

### Running Code Generation

```bash
# One-time generation
dart run build_runner build --delete-conflicting-outputs

# Watch mode (recommended during development)
dart run build_runner watch --delete-conflicting-outputs

# Clean generated files
dart run build_runner clean
```

### Generated Files

Convention: `*.g.dart` files are generated
- **Never edit manually**
- **Include in .gitignore** (optional, team preference)
- **Regenerate after pulling changes**

Example:
```dart
// auth_repository.dart
@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepository(ref.read(dioProvider));
}

// Generated: auth_repository.g.dart
// Contains: authRepositoryProvider
```

---

## App Initialization Flow

### Startup Sequence

```
main()
  ├─> Initialize Flutter bindings
  ├─> Preserve native splash screen
  ├─> Initialize Sentry
  ├─> Create ProviderContainer
  ├─> Register error handlers
  └─> Run app with AppStartupWidget
       │
       └─> AppStartupWidget
            ├─> Load local storage
            ├─> Load secure storage
            ├─> Attempt auto-login
            ├─> Initialize analytics
            └─> Build MyApp
                 └─> MaterialApp with GoRouter
```

### AppStartupWidget

Handles async initialization before showing main UI:

```dart
final appStartupProvider = FutureProvider<void>((ref) async {
  // Load dependencies
  await ref.watch(localStorageRepositoryProvider.future);
  await ref.watch(secureStorageRepositoryProvider.future);
  
  // Attempt auto-login
  await ref.watch(userControllerProvider.notifier).loadUser();
  
  // Initialize services
  AnalyticsUserIdentityService(ref);
});
```

Shows:
- Loading screen while initializing
- Error screen with retry on failure
- Main app when ready

---

## Shared Widgets

### GuardWidget

Automatic loading and error handling wrapper:

```dart
GuardWidget(
  child: YourContentWidget(),
)
```

Features:
- Shows loading dialog during API calls
- Displays error dialogs automatically
- Dismisses loading on completion
- Integrates with `LoadingStateInterceptor`

### Custom Components

Located in `lib/shared_widgets/`:

- **app_button.dart**: Styled button component
- **app_text_field.dart**: Form input with validation
- **app_dialog.dart**: Custom dialog wrapper
- **app_bottom_sheet.dart**: Bottom sheet component
- **pagination_list.dart**: Infinite scroll list
- **async_error_widget.dart**: AsyncValue error display
- **search_field.dart**: Search input component

### Usage Pattern

```dart
AppButton(
  onPressed: () => handleLogin(),
  label: context.localizations.loginButton,
)

AppTextField(
  controller: emailController,
  validator: Validators.email,
  labelText: context.localizations.email,
)
```

---

## Best Practices & Conventions

### Code Organization

1. **Feature-First**: Group by feature, not by layer
2. **Barrel Files**: Use when beneficial, avoid over-use
3. **Naming**: Clear, descriptive names following Dart conventions

### State Management

1. **Immutability**: Use immutable models
2. **AsyncValue**: Handle loading/error states properly
3. **Provider Scope**: Keep providers scoped appropriately
4. **Dispose**: Clean up resources in Notifier classes

### API Calls

1. **Repository Pattern**: All API calls through repositories
2. **Error Handling**: Use try-catch, return null on error
3. **Type Safety**: Strong typing for request/response
4. **Cancellation**: Support request cancellation when needed

### UI Development

1. **Responsive**: Design for multiple screen sizes
2. **Accessibility**: Use semantic labels
3. **Dark Mode**: Test both themes
4. **Localization**: Externalize all strings

### Testing

1. **Coverage**: Aim for >80% code coverage
2. **Unit Tests**: Test business logic in isolation
3. **Widget Tests**: Test UI components
4. **Integration**: Test critical user flows

### Performance

1. **Build Methods**: Keep lightweight
2. **Images**: Use cached network images
3. **Lists**: Use lazy loading with pagination
4. **Rebuilds**: Minimize with proper provider selection

---

## Future Enhancements

### Planned Features

1. **Push Notifications**
   - Firebase Cloud Messaging integration
   - Local notification handling
   - Deep linking from notifications

2. **Google Sign-In**
   - OAuth flow implementation
   - Account linking
   - Cross-platform support

3. **Deep Linking**
   - Universal links (iOS)
   - App links (Android)
   - Web URL handling

4. **CI/CD Pipeline**
   - Automated testing
   - Build automation
   - Distribution to stores

5. **Performance Monitoring**
   - Firebase Performance
   - Custom metrics
   - Network monitoring

6. **Home Widgets**
   - iOS widgets
   - Android widgets
   - Shared data layer

### Technical Debt

- Complete Mixpanel integration
- Add more comprehensive error recovery
- Implement offline-first architecture
- Add more unit test coverage
- Document all public APIs

---

## Troubleshooting

### Common Issues

#### Build Errors After Pull

**Problem**: Missing generated files
```bash
# Solution
dart run build_runner build --delete-conflicting-outputs
```

#### Flavor Build Fails

**Problem**: Missing environment variables
```bash
# Solution: Always include dart-defines
flutter run --flavor dev \
  --dart-define=SENTRY_DSN=your_dsn \
  --dart-define=APP_STORE_ID=your_id
```

#### Provider Not Found

**Problem**: Provider not generated
```bash
# Solution: Check for @riverpod annotation and regenerate
dart run build_runner build --delete-conflicting-outputs
```

#### Localization Not Working

**Problem**: Missing generated localization files
```bash
# Solution
flutter gen-l10n
```

### Debug Tools

1. **Riverpod Inspector**: Use Riverpod DevTools
2. **Network Logging**: Enable `LoggerDioInterceptor` in debug
3. **Layout Issues**: Use Flutter Inspector
4. **Performance**: Use Performance Overlay

---

## Contributing Guidelines

### Code Style

- Follow official Dart style guide
- Use `flutter_lints` rules
- Run `dart format .` before committing
- Use meaningful commit messages

### Pull Request Process

1. Create feature branch from `develop`
2. Implement feature with tests
3. Run all tests locally
4. Update documentation if needed
5. Submit PR with description
6. Address review comments

### Testing Requirements

- New features must include tests
- Bug fixes should include regression tests
- Maintain or improve code coverage
- Integration tests for critical flows

---

## Resources

### Official Documentation
- [Flutter Docs](https://docs.flutter.dev/)
- [Riverpod Docs](https://riverpod.dev/)
- [GoRouter Docs](https://pub.dev/packages/go_router)

### Architecture References
- [Andrea Bizzotto - Riverpod Architecture](https://codewithandrea.com/articles/flutter-app-architecture-riverpod-introduction/)
- [Riverpod Generator](https://codewithandrea.com/articles/flutter-riverpod-generator/)
- [GoRouter Navigation](https://codewithandrea.com/articles/flutter-bottom-navigation-bar-nested-routes-gorouter/)

### Community
- [Flutter Community](https://flutter.dev/community)
- [Riverpod Discord](https://discord.gg/Bbumvlg)

---

## License

[Specify your license here]

---

## Changelog

### Version 1.0.0 (Current)
- Initial base app setup
- Authentication system
- User profile management
- Settings with persistence
- Multi-flavor support
- Firebase integration
- Sentry integration
- Complete theming system
- Localization (EN/IT)

---

**Last Updated**: October 2025
**Maintained By**: [Your Team/Name]

