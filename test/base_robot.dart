import 'package:base_app/l10n/app_localizations.dart';
import 'package:base_app/main.dart';
import 'package:base_app/routing/app_router.dart';
import 'package:base_app/shared_widgets/app_startup_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'mocks.dart' as mocks;

class BaseRobot {
  final WidgetTester tester;

  BaseRobot(this.tester);

  Future<void> pumpApp(ProviderContainer container) async {
    final listener = mocks.Listener<AsyncValue<void>>();
    container.listen(
      appStartupProvider,
      listener.call,
      fireImmediately: true,
    );

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: AppStartupWidget(
          onLoaded: (context) => const MyApp(),
        ),
      ),
    );

  }

  Future<void> pumpWidget(Widget widget, ProviderContainer? container) async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container ?? ProviderContainer(),
        child: MaterialApp(
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Scaffold(body: widget),
        ),
      ),
    );
  }

  Future<void> pumpRouterWidget(
      Widget widget, ProviderContainer? container) async {
    const initialLocation = '/initial';

    final router = GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: initialLocation,
          builder: (context, state) => Scaffold(body: widget),
        ),
        ...RoutesName.values.map(
          (e) => GoRoute(
            path: '/${e.name}',
            name: e.name,
            builder: (context, state) =>
                Container(key: Key('route_${e.toString()}')),
          ),
        ),
      ],
    );

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container ?? ProviderContainer(),
        child: MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
        ),
      ),
    );
  }

  void findOneWidgetByKey(Key key) {
    expect(find.byKey(key), findsOneWidget);
  }

  void findOneWidgetByText(String text) {
    expect(find.text(text), findsOneWidget);
  }

  void findNoWidgetByKey(Key key) {
    expect(find.byKey(key), findsNothing);
  }

  void findNoWidgetByText(String text) {
    expect(find.text(text), findsNothing);
  }

  Future<void> tapByKey(Key key) async {
    await tester.tap(find.byKey(key));
    await tester.pumpAndSettle();
  }

  Future<void> tapByText(String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  Future<void> longPressByKey(Key key) async {
    await tester.longPress(find.byKey(key));
    await tester.pumpAndSettle();
  }

  Future<void> longPressByText(String text) async {
    await tester.longPress(find.text(text));
    await tester.pumpAndSettle();
  }

  Future<void> enterTextByKey(Key key, String text,
      {bool submit = true}) async {
    await tester.enterText(find.byKey(key), text);
    await tester.pumpAndSettle();
    if (submit) {
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
    }
  }

  checkWidgetHasText(String widgetKey, String text) {
    expect(find.descendant(of: find.byKey(Key(widgetKey)), matching: find.text(text)), findsOneWidget);
  }

  Future<void> scrollAtKeyByOffset(Key key, Offset offset) async {
    await tester.drag(find.byKey(key).first, offset);
    await tester.pumpAndSettle();
  }
}
