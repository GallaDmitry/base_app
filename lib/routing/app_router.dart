import 'package:base_app/features/app_screen.dart';
import 'package:base_app/features/home/home_screen.dart';
import 'package:base_app/features/movie_details/presentation/ui/movie_details_screen.dart';
import 'package:base_app/features/movies/presentation/ui/movies_screen.dart';
import 'package:base_app/features/shared_features/auth/presentation/controller/user_controller.dart';
import 'package:base_app/features/shared_features/auth/presentation/ui/forgot_password_screen.dart';
import 'package:base_app/features/shared_features/user_profile/presentation/ui/change_pwd_page.dart';
import 'package:base_app/features/shared_features/user_profile/presentation/ui/settings_page.dart';
import 'package:base_app/features/shared_features/user_profile/presentation/ui/user_profile_screen.dart';
import 'package:base_app/utils/monitoring/analytics_facade.dart';
import 'package:base_app/utils/monitoring/logger_navigator_observer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../features/shared_features/auth/presentation/ui/login_screen.dart';
import '../features/shared_features/auth/presentation/ui/register_screen.dart';
import '../features/shared_features/user_profile/presentation/ui/user_info_page.dart';

enum RoutesName {
  login,
  register,
  forgotPassword,
  home,
  movieDetails,
  profile,
  userInfo,
  settings,
  changePwd,
}

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorHomeKey = GlobalKey<NavigatorState>(debugLabel: 'shellHome');
final _shellNavigatorProfileKey = GlobalKey<NavigatorState>(debugLabel: 'shellProfile');

final goRouterProvider = Provider<GoRouter>(
  (ref) {
    final loggedUser = ref.watch(userControllerProvider);
    return GoRouter(
      initialLocation: '/home',
      debugLogDiagnostics: false,
      navigatorKey: _rootNavigatorKey,
      observers: [
        SentryNavigatorObserver(),
        LoggerNavigatorObserver(ref.read(analyticsFacadeProvider)),
      ],
      redirect: (context, state) {
        /*if (loggedUser != null) {
          if (state.uri.path == '/login') {
            return '/home';
          }

          if(loggedUser.isGuest) {
            if (state.uri.path.startsWith('/profile')) {
              return '/profile/settings';
            }
          }
        } else {
          if (state.uri.path.startsWith('/home')) {
            return '/login';
          }
        }*/
        return null;
      },
      routes: [
        GoRoute(
          path: '/login',
          name: RoutesName.login.name,
          builder: (context, state) => const LoginScreen(),
          routes: [
            GoRoute(
              path: 'forgot-password',
              name: RoutesName.forgotPassword.name,
              builder: (context, state) => const ForgotPasswordScreen(),
            ),
          ],
        ),
        GoRoute(
          path: '/register',
          name: RoutesName.register.name,
          builder: (context, state) => const RegisterScreen(),
        ),
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return AppScreen(
              navigationShell: navigationShell,
            );
          },
          branches: [
            StatefulShellBranch(
              navigatorKey: _shellNavigatorHomeKey,
              routes: [
                GoRoute(
                    path: '/home',
                    name: RoutesName.home.name,
                    pageBuilder: (context, state) => const NoTransitionPage(
                          child: MoviesScreen(),
                        ),
                    routes: [
                      GoRoute(
                        path: 'movie/:id',
                        name: RoutesName.movieDetails.name,
                        builder: (context, state) {
                          final movieId = int.tryParse(
                                state.pathParameters['id'] ?? '',
                              );
                          if (movieId != null) {
                            return MovieDetailsScreen(id: movieId);
                          } else {
                            return Scaffold(
                              appBar: AppBar(
                                title: const Text('Error'),
                              ),
                              body: const Center(
                                child: Text('Invalid movie ID'),
                              ),
                            );
                          }
                        },
                      )
                    ]),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _shellNavigatorProfileKey,
              routes: [
                GoRoute(
                  path: '/profile',
                  name: RoutesName.profile.name,
                  pageBuilder: (context, state) =>
                      const NoTransitionPage(child: UserProfileScreen()),
                  routes: [
                    GoRoute(
                      path: 'settings',
                      name: RoutesName.settings.name,
                      pageBuilder: (context, state) => CustomTransitionPage(
                        transitionsBuilder: (context, animation, _, child) => _slideInPage(
                          child,
                          animation,
                          offset: const Offset(1, 0),
                        ),
                        child: const SettingsPage(),
                      ),
                      builder: (context, state) => const SettingsPage(),
                    ),
                    GoRoute(
                      path: 'change_pwd',
                      name: RoutesName.changePwd.name,
                      pageBuilder: (context, state) => CustomTransitionPage(
                        transitionsBuilder: (context, animation, _, child) => _slideInPage(
                          child,
                          animation,
                          offset: const Offset(1, 0),
                        ),
                        child: const ChangePwdPage(),
                      ),
                      builder: (context, state) => const ChangePwdPage(),
                    ),
                    GoRoute(
                      path: 'user_info',
                      name: RoutesName.userInfo.name,
                      pageBuilder: (context, state) => CustomTransitionPage(
                        transitionsBuilder: (context, animation, _, child) => _slideInPage(
                          child,
                          animation,
                          offset: const Offset(1, 0),
                        ),
                        child: const UserInfoPage(),
                      ),
                      builder: (context, state) => const UserInfoPage(),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  },
);

_slideInPage(child, animation, {offset = const Offset(0, 1)}) {
  final curvedAnimation = CurvedAnimation(
    parent: animation,
    curve: Curves.easeInOut,
  );
  return SlideTransition(
    position: Tween<Offset>(
      begin: offset,
      end: Offset.zero,
    ).animate(curvedAnimation),
    child: child,
  );
}
