import 'package:base_app/features/shared_features/auth/presentation/controller/user_controller.dart';
import 'package:base_app/features/shared_features/user_profile/presentation/ui/user_profile_screen.dart';
import 'package:base_app/routing/app_router.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../../base_robot.dart';
import '../../../../../fake_data.dart';
import '../../../../../mocks.dart';

void main() {
  late ProviderContainer container;
  late UserController userController;

  setUp(() async {
    userController = MockUserControllerInit();
    container = ProviderContainer(overrides: [
      userControllerProvider.overrideWith(() => userController),
    ]);
  });

  testWidgets('UserScreen shows the user data correctly',
      (WidgetTester tester) async {
    final r = BaseRobot(tester);

    await r.pumpRouterWidget(const UserProfileScreen(), container);

    r.findOneWidgetByText(fakeUser.userName);
    r.findOneWidgetByText(fakeUser.userName);
  });

  group('Button interactions', () {
    testWidgets('UserInformation navigates to userInfo screen',
        (WidgetTester tester) async {
      final r = BaseRobot(tester);

      await r.pumpRouterWidget(const UserProfileScreen(), container);
      await r.tapByKey(const Key('user_info'));

      r.findOneWidgetByKey(Key('route_${RoutesName.userInfo.toString()}'));
    });

    testWidgets('ChangePassword navigates to changePassword screen',
        (WidgetTester tester) async {
      final r = BaseRobot(tester);

      await r.pumpRouterWidget(const UserProfileScreen(), container);
      await r.tapByKey(const Key('change_password'));

      r.findOneWidgetByKey(Key('route_${RoutesName.changePwd.toString()}'));
    });

    testWidgets('Settings navigates to settings screen',
        (WidgetTester tester) async {
      final r = BaseRobot(tester);

      await r.pumpRouterWidget(const UserProfileScreen(), container);
      await r.tapByKey(const Key('settings'));

      r.findOneWidgetByKey(Key('route_${RoutesName.settings.toString()}'));
    });

    testWidgets('Logout logs out the user', (WidgetTester tester) async {
      final r = BaseRobot(tester);

      await r.pumpRouterWidget(const UserProfileScreen(), container);
      when(() => userController.logout()).thenAnswer((_) async => true);
      await r.tapByKey(const Key('logout'));

      verify(() => userController.logout()).called(1);
    });
  });
}
