import 'package:flutter/material.dart';
import 'package:base_app/utils/extensions/build_context.dart';
import 'package:go_router/go_router.dart';

class BottomNavScaffold extends StatefulWidget {
  final StatefulNavigationShell navigationShell;
  final List<String> titles;
  final List<IconData> icons;
  final Widget? floatingActionButton;

  const BottomNavScaffold({
    super.key,
    required this.navigationShell,
    required this.titles,
    required this.icons,
    this.floatingActionButton,
  });

  @override
  State<BottomNavScaffold> createState() => _BottomNavScaffoldState();
}

class _BottomNavScaffoldState extends State<BottomNavScaffold> {
  void _goBranch(int index) {
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.navigationShell,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 1,
              offset: const Offset(0, -1),
            ),
          ],
        ),
        child: NavigationBar(
          elevation: 0,
          height: 60,
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          indicatorColor: Colors.transparent,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
          selectedIndex: widget.navigationShell.currentIndex,
          surfaceTintColor: Colors.transparent,
          onDestinationSelected: _goBranch,
          destinations: List.generate(
            widget.icons.length,
            (index) => NavigationDestination(
              icon: Icon(
                widget.icons[index],
                size: 30,
                color: widget.navigationShell.currentIndex == index
                    ? Theme.of(context).colorScheme.primary
                    : context.colors.onTertiaryContainer,
              ),
              label: widget.titles[index],
            ),
          ),
        ),
      ),
    );
  }
}
