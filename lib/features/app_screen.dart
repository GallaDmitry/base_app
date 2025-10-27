import 'package:base_app/features/shared_features/auth/application/auth_service.dart';
import 'package:base_app/shared_widgets/app_bottom_nav_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AppScreen extends ConsumerWidget {
  final StatefulNavigationShell navigationShell;

  const AppScreen({
    super.key,
    required this.navigationShell,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoggedIn = ref.watch(isLoggedInProvider);

    final navTitles = [
      'Home',
      isLoggedIn ? 'Profile' : 'Settings',
    ];

    final navIcons = [
      Icons.home,
      isLoggedIn ? Icons.person : Icons.settings,
    ];

    return BottomNavScaffold(
      navigationShell: navigationShell,
      titles: navTitles,
      icons: navIcons,
    );
  }
}
