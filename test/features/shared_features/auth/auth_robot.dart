import 'package:flutter/cupertino.dart';

import '../../../base_robot.dart';

class AuthRobot extends BaseRobot {
  AuthRobot(super.tester);

  Future<void> enterCredentialsAndLogin(String email, String password) async {
    await enterTextByKey(const Key('email_field'), email);
    await enterTextByKey(const Key('password_field'), password);
    await tapByKey(const Key('login_button'));
  }

  Future<void> registerWithInfo(String email, String username, String password) async {
    await enterTextByKey(const Key('email_field'), email);
    await enterTextByKey(const Key('username_field'), username);
    await enterTextByKey(const Key('password_field'), password);
    await enterTextByKey(const Key('confirm_password_field'), password);
    await tapByKey(const Key('register_button'));
  }
}
