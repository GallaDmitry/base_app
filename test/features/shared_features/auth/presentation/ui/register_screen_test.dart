import 'package:base_app/features/shared_features/auth/presentation/controller/user_controller.dart';
import 'package:base_app/features/shared_features/auth/presentation/ui/register_screen.dart';
import 'package:base_app/routing/app_router.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../../base_robot.dart';
import '../../../../../mocks.dart';

void main() {
  late ProviderContainer container;
  late UserController userController;

  setUp(() {
    userController = MockUserController();
    container = ProviderContainer(overrides: [
      userControllerProvider.overrideWith(() => userController),
    ]);
  });

  testWidgets('Correct validation errors are shown',
      (WidgetTester tester) async {
    final r = BaseRobot(tester);

    await r.pumpRouterWidget(const RegisterScreen(), container);

    await r.tapByKey(const Key('register_button'));

    r.findOneWidgetByText('Please enter your email');
    r.findOneWidgetByText('Please enter your password');
    r.findOneWidgetByText('Please confirm your password');

    /// Invalid email
    await r.enterTextByKey(const Key('email_field'), 'dsaa');
    await r.enterTextByKey(const Key('password_field'), 'dsab');
    await r.enterTextByKey(const Key('confirm_password_field'), 'dsabds');

    await r.tapByKey(const Key('register_button'));

    r.findOneWidgetByText('Please enter a valid email');
    r.findOneWidgetByText('Password must be at least 6 characters long');
    r.findOneWidgetByText('Passwords do not match');
  });

  testWidgets('Login button navigates to the LoginScreen',
      (WidgetTester tester) async {
    final r = BaseRobot(tester);

    await r.pumpRouterWidget(const RegisterScreen(), container);

    await r.tapByKey(const Key('login_button'));

    r.findOneWidgetByKey(Key('route_${RoutesName.login.toString()}'));
  });

  testWidgets('Register calls the register method from the UserController',
      (WidgetTester tester) async {
    final r = BaseRobot(tester);

    await r.pumpRouterWidget(const RegisterScreen(), container);

    when(() => userController.register(
          email: any(named: 'email'),
          username: any(named: 'username'),
          password: any(named: 'password'),
          confirmPassword: any(named: 'confirmPassword'),
        )).thenAnswer((_) async {});

    await r.enterTextByKey(const Key('email_field'), 'test@test.com');
    await r.enterTextByKey(const Key('username_field'), 'test');
    await r.enterTextByKey(const Key('password_field'), 'password');
    await r.enterTextByKey(const Key('confirm_password_field'), 'password');

    await r.tapByKey(const Key('register_button'));

    verify(
      () => userController.register(
        email: 'test@test.com',
        username: 'test',
        password: 'password',
        confirmPassword: 'password',
      ),
    ).called(1);
  });
}
