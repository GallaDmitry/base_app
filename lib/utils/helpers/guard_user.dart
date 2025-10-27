import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../routing/app_router.dart';
import '../../shared_models/app_user.dart';
import '../../shared_widgets/app_dialog.dart';
import 'package:base_app/utils/helpers/show_app_dialog.dart';

guardUser(BuildContext context, AppUser? user) {
  if (user == null) {
    showAppDialog(
      context,
      ActionDialog(
        title: context.loc.loginRequired,
        description: context.loc.loginRequiredExplanation,
        positiveButton: context.loc.login,
        positiveCallback: () => context.goNamed(RoutesName.login.name),
      ),
    );
    return false;
  } else {
    return true;
  }
}
