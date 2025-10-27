import 'package:base_app/features/shared_features/auth/presentation/ui/forgot_password_screen.dart';
import 'package:base_app/features/shared_features/auth/repository/auth_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../../base_robot.dart';
import '../../../../../mocks.dart';

void main() {
  late ProviderContainer container;
  late AuthRepository authRepository;

  setUp(() {
    authRepository = MockAuthRepository();
    container = ProviderContainer(overrides: [
      authRepositoryProvider.overrideWith((ref) => authRepository),
    ]);
  });

  testWidgets('Correct validation errors are shown',
      (WidgetTester tester) async {
    final r = BaseRobot(tester);

    await r.pumpRouterWidget(const ForgotPasswordScreen(), container);

    await r.tapByKey(const Key('reset_pwd_button'));
    r.findOneWidgetByText('Please enter your email');

    /// Invalid email
    await r.enterTextByKey(const Key('email_field'), 'dsaa');

    await r.tapByKey(const Key('reset_pwd_button'));

    r.findOneWidgetByText('Please enter a valid email');
  });

  testWidgets('ResetPwd calls the resetPassword method from the AuthRepository',
      (WidgetTester tester) async {
    final r = BaseRobot(tester);

    await r.pumpRouterWidget(const ForgotPasswordScreen(), container);

    when(() => authRepository.resetPassword(email: any(named: 'email')))
        .thenAnswer((_) async => true);

    await r.enterTextByKey(const Key('email_field'), 'test@test.com');
    await r.tapByKey(const Key('reset_pwd_button'));

    verify(() => authRepository.resetPassword(email: 'test@test.com'))
        .called(1);
  });
}
