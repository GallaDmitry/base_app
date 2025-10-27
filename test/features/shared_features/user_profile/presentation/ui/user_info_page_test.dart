import 'package:base_app/features/shared_features/auth/presentation/controller/user_controller.dart';
import 'package:base_app/features/shared_features/user_profile/presentation/ui/user_info_page.dart';
import 'package:base_app/features/shared_features/user_profile/repository/user_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../../base_robot.dart';
import '../../../../../fake_data.dart';
import '../../../../../mocks.dart';

void main() {
  late ProviderContainer container;
  late UserRepository userRepository;
  late UserController userController;

  setUp(() {
    userRepository = MockUserRepository();
    userController = MockUserControllerInit();
    container = ProviderContainer(overrides: [
      userRepositoryProvider.overrideWith((ref) => userRepository),
      userControllerProvider.overrideWith(() => userController),
    ]);
  });

  testWidgets('Loads data correctly from the UserController',
      (WidgetTester tester) async {
    final r = BaseRobot(tester);

    await r.pumpRouterWidget(const UserInfoPage(), container);

    r.checkWidgetHasText('user_name_field', fakeUser.userName);
    r.checkWidgetHasText('email_field', fakeUser.email);
    r.findNoWidgetByKey(const Key('save_button'));
  });

  testWidgets('Correct validation errors are shown',
      (WidgetTester tester) async {
    final r = BaseRobot(tester);

    await r.pumpRouterWidget(const UserInfoPage(), container);

    await r.enterTextByKey(const Key('user_name_field'), '');
    await r.enterTextByKey(const Key('email_field'), '');

    await r.tapByKey(const Key('save_button'));
    r.findOneWidgetByText('This field is required');
    r.findOneWidgetByText('Please enter your email');

    /// Invalid email
    await r.enterTextByKey(const Key('email_field'), 'dsaxdza');
    await r.tapByKey(const Key('save_button'));

    r.findOneWidgetByText('Please enter a valid email');
  });

  testWidgets('Save buttons validation calls updateUserInfo of the UserRepository',
          (WidgetTester tester) async {
        final r = BaseRobot(tester);

        await r.pumpRouterWidget(const UserInfoPage(), container);

        await r.enterTextByKey(const Key('email_field'), 'test@test.it');
        await r.enterTextByKey(const Key('user_name_field'), 'TEST USER');

        when(() => userRepository.updateUserInfo(
          id: any(named: 'id'),
          username: any(named: 'username'),
          email: any(named: 'email'),
        )).thenAnswer((_) async => true);

        await r.tapByKey(const Key('save_button'));

        verify(() => userRepository.updateUserInfo(
          id: fakeUser.id,
          username : 'TEST USER',
          email: 'test@test.it'
        )).called(1);
      });

  testWidgets('DeleteAccount calls shows confirmation dialog',
      (WidgetTester tester) async {
    final r = BaseRobot(tester);

    await r.pumpRouterWidget(const UserInfoPage(), container);

    when(() => userRepository.deleteUserProfile(
          id: any(named: 'id'),
        )).thenAnswer((_) async => true);

    await r.tapByKey(const Key('delete_account_button'));
    r.findOneWidgetByText('Confirm delete account');

    await r.tapByKey(const Key('positiveAlertBtn'));
    verify(() => userRepository.deleteUserProfile(id: fakeUser.id)).called(1);
  });
}
