import 'package:base_app/features/shared_features/auth/presentation/controller/user_controller.dart';
import 'package:base_app/features/shared_features/auth/presentation/ui/login_screen.dart';
import 'package:base_app/features/shared_features/auth/repository/auth_repository.dart';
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
      credentialsProvider
          .overrideWith((ref) => ['test@test.it', 'PasswordTest']),
    ]);
  });

  testWidgets(
      'LoginScreen has a form with email and password fields correctly loaded from the credentialsProvider',
      (WidgetTester tester) async {
    final r = BaseRobot(tester);

    await r.pumpRouterWidget(const LoginScreen(), container);

    r.findOneWidgetByText('test@test.it');
    r.findOneWidgetByText('PasswordTest');
  });

  testWidgets('Correct validation errors are shown',
      (WidgetTester tester) async {
    final r = BaseRobot(tester);

    await r.pumpRouterWidget(const LoginScreen(), container);

    /// Empty fields
    await r.enterTextByKey(const Key('email_field'), '');
    await r.enterTextByKey(const Key('password_field'), '');

    await r.tapByKey(const Key('login_button'));

    r.findOneWidgetByText('Please enter your email');
    r.findOneWidgetByText('Please enter your password');

    /// Invalid email
    await r.enterTextByKey(const Key('email_field'), 'dsaa');
    await r.enterTextByKey(const Key('password_field'), 'dsab');

    await r.tapByKey(const Key('login_button'));

    r.findOneWidgetByText('Please enter a valid email');
    r.findOneWidgetByText('Password must be at least 6 characters long');
  });

  testWidgets('Register button navigates to the RegisterScreen',
      (WidgetTester tester) async {
    final r = BaseRobot(tester);

    await r.pumpRouterWidget(const LoginScreen(), container);

    await r.tapByKey(const Key('register_button'));

    r.findOneWidgetByKey(Key('route_${RoutesName.register.toString()}'));
  });

  testWidgets('ForgotPwd button navigates to the ForgotPasswordScreen',
      (WidgetTester tester) async {
    final r = BaseRobot(tester);

    await r.pumpRouterWidget(const LoginScreen(), container);

    await r.tapByKey(const Key('forgot_pwd_button'));

    r.findOneWidgetByKey(Key('route_${RoutesName.forgotPassword.toString()}'));
  });

  testWidgets('Login calls the login method from the UserController',
      (WidgetTester tester) async {
    final r = BaseRobot(tester);

    await r.pumpRouterWidget(const LoginScreen(), container);

    when(() => userController.login(
          username: any(named: 'username'),
          password: any(named: 'password'),
          remember: any(named: 'remember'),
        )).thenAnswer((_) async {});
    await r.tapByKey(const Key('login_button'));

    verify(() => userController.login(
        username: 'test@test.it', password: 'PasswordTest', remember: true)).called(1);
  });
}
