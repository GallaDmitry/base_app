import 'package:base_app/features/shared_features/user_profile/presentation/ui/change_pwd_page.dart';
import 'package:base_app/features/shared_features/user_profile/repository/user_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../../base_robot.dart';
import '../../../../../mocks.dart';

void main() {
  late ProviderContainer container;
  late UserRepository userRepository;

  setUp(() {
    userRepository = MockUserRepository();
    container = ProviderContainer(overrides: [
      userRepositoryProvider.overrideWith((ref) => userRepository),
    ]);
  });

  testWidgets('Correct validation errors are shown',
          (WidgetTester tester) async {
        final r = BaseRobot(tester);

        await r.pumpRouterWidget(const ChangePwdPage(), container);

        await r.tapByKey(const Key('change_pwd_button'));
        r.findOneWidgetByText('Please enter your password');
        r.findOneWidgetByText('Please confirm your password');

        /// Invalid email
        await r.enterTextByKey(const Key('pwd_field'), 'dsaa');
        await r.enterTextByKey(const Key('confirm_pwd_field'), 'dsaxdza');

        await r.tapByKey(const Key('change_pwd_button'));

        r.findOneWidgetByText('Password must be at least 6 characters long');
        r.findOneWidgetByText('Passwords do not match');
      });

  testWidgets('ResetPwd calls the resetPassword method from the AuthRepository',
          (WidgetTester tester) async {
        final r = BaseRobot(tester);

        await r.pumpRouterWidget(const ChangePwdPage(), container);

        when(() => userRepository.changePassword(password: any(named: 'password'), confirmPassword: any(named: 'confirmPassword')))
            .thenAnswer((_) async => true);

        await r.enterTextByKey(const Key('pwd_field'), 'password');
        await r.enterTextByKey(const Key('confirm_pwd_field'), 'password');
        await r.tapByKey(const Key('change_pwd_button'));

        verify(() => userRepository.changePassword(password: 'password', confirmPassword: 'password'))
            .called(1);
      });
}
