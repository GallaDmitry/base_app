import 'package:flutter/material.dart';
import 'package:base_app/shared_widgets/app_text.dart';

showLoadingDialog(context, {String? message}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const CircularProgressIndicator(),
        const SizedBox(height: 20.0),
        AppTextBm(
          message ?? 'Loading...',
          color: Colors.white,
        )
      ],
    ),
  );
}

dismissLoadingDialog(context) {
  if (Navigator.of(context).canPop()) {
    Navigator.of(context, rootNavigator: true).pop();
  }
}
