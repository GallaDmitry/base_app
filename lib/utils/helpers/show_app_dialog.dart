import 'package:flutter/material.dart';
import '../../shared_widgets/app_dialog.dart';

Future<T?> showAppDialog<T extends Object?>(BuildContext context, Widget widget,
    {containsTextField = false,
    initialOffset = 1.0,
    finalOffset = -.25,
    dismissible = true}) {
  return showGeneralDialog(
    barrierDismissible: dismissible,
    barrierColor: MediaQuery.of(context).platformBrightness == Brightness.dark
        ? Colors.black.withOpacity(0.75)
        : Colors.black.withOpacity(0.5),
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    context: context,
    pageBuilder: (BuildContext context, Animation anim, _) {
      return widget;
    },
    transitionDuration: const Duration(milliseconds: 300),
    transitionBuilder: (context, anim1, anim2, child) {
      return SlideTransition(
        position: Tween(
                begin: Offset(0, initialOffset),
                end: Offset(0, containsTextField ? 0 : finalOffset))
            .animate(anim1),
        child: child,
      );
    },
  );
}

showErrorDialog(
  BuildContext context, {
  required String error,
}) {
  showAppDialog(
    context,
    GeneralErrorDialog(
      error: error,
    ),
  );
}
