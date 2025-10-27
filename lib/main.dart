import 'package:base_app/exceptions/api_exception.dart';
import 'package:base_app/features/shared_features/user_profile/presentation/controller/settings_controller.dart';
import 'package:base_app/l10n/app_localizations.dart';
import 'package:base_app/utils/constants.dart';
import 'package:base_app/utils/helpers/app_version_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'dart:ui';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'env/env.dart';
import 'env/flavor.dart';
import 'exceptions/error_logger.dart';
import 'features/shared_features/auth/repository/auth_repository.dart';
import 'routing/app_router.dart';
import 'shared_repository/local_storage_repository.dart';
import 'shared_widgets/app_startup_widget.dart';
import 'utils/monitoring/analytics_facade.dart';
import 'utils/theme/dark_theme.dart';
import 'utils/theme/light_theme.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/L10n.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await SentryFlutter.init(
    (options) {
      options.dsn = Env.sentryDsn;
      options.environment = getFlavor().name;
      options.beforeSend = (SentryEvent event, Hint hint) async {
        if (!kReleaseMode) {
          return null;
        } //only send errors in release mode

        final exception = event.throwable;
        if (exception is ConnectionException) {
          //Decide which errors to skip for monitoring
          return null;
        }

        return event;
      };
    },
  );

  ///INITIALIZE ADS
  //MobileAds.instance.initialize();

  final container = ProviderContainer(
    overrides: [],
  );

  final errorLogger = container.read(errorLoggerProvider);
  registerErrorHandlers(errorLogger);

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: AppStartupWidget(
        onLoaded: (context) => const MyApp(),
      ),
    ),
  );
}

void registerErrorHandlers(ErrorLogger errorLogger) {
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    //FirebaseCrashlytics.instance.recordFlutterFatalError(details);
    errorLogger.logException(details.exception, details.stack, 'FlutterError');
  };
  PlatformDispatcher.instance.onError = (Object error, StackTrace stackTrace) {
    errorLogger.logException(error, stackTrace, 'PlatformDispatcher');
    //FirebaseCrashlytics.instance.recordError(error, stackTrace);
    return true;
  };
  ErrorWidget.builder = (FlutterErrorDetails details) {
    errorLogger.logException(details.exception, details.stack, 'ErrorWidget');
    return Material(
      child: Center(
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'An error occurred',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              gapH12,
              Text(
                "${details.exception}",
                style: const TextStyle(
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  };
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  Widget build(BuildContext context) {
    final goRouter = ref.watch(goRouterProvider);
    final settings = ref.watch(settingsControllerProvider);
    return MaterialApp.router(
      theme: lightTheme,
      darkTheme: darkTheme,
      routerConfig: goRouter,
      themeMode: settings.isDarkMode != null
          ? (settings.isDarkMode! ? ThemeMode.dark : ThemeMode.light)
          : null,
      locale: settings.locale != null ? Locale(settings.locale!) : null,
      supportedLocales: L10n.all,
      localizationsDelegates:  [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      debugShowCheckedModeBanner: false,
    );
  }
}

final appStartupProvider = FutureProvider.autoDispose<void>((ref) async {
  ref.onDispose(() {
    ///SHOULD DISPOSE ALL INITIALIZED PROVIDERS

    ///Auth
    ref.invalidate(currentUserProvider);
    ref.invalidate(credentialsProvider);

    ///Storage
    ref.invalidate(localStorageRepositoryProvider);

    ///Settings
    ref.invalidate(savedSettingsProvider);

    ///UTILS
    ref.invalidate(appVersionProvider);
  });

  ///Auth
  await ref.watch(currentUserProvider.future);
  await ref.watch(credentialsProvider.future);

  ///Storage
  await ref.watch(localStorageRepositoryProvider.future);

  ///Settings
  await ref.watch(savedSettingsProvider.future);

  ///Firebase
  await ref.watch(firebaseProvider.future);

  ///UTILS
  await ref.watch(appVersionProvider.future);
  ref.read(analyticsUserIdentityServiceProvider);
});

final firebaseProvider = FutureProvider<FirebaseApp>((ref) {
  return Firebase.initializeApp();
});
