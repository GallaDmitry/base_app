import 'package:flutter/material.dart';
import '../theme/colors.dart';

showAppSnackBar(BuildContext context, String text, bool isError){
  ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            text, style: Theme
            .of(context)
            .primaryTextTheme
            .bodyMedium!
            .copyWith(color: AppColors.textNormalDark)),
        backgroundColor: isError? Theme
            .of(context)
            .colorScheme
            .error :
        AppColors.textError,
        duration: const Duration(milliseconds: 1500),
      )
  );
}