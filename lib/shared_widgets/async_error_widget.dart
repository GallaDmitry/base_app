import 'package:base_app/shared_widgets/app_button.dart';
import 'package:base_app/shared_widgets/app_text.dart';
import 'package:base_app/utils/constants.dart';
import 'package:base_app/utils/theme/colors.dart';
import 'package:flutter/material.dart';

class AsyncErrorWidget extends StatelessWidget {
  final String error;
  final Function onRetry;

  const AsyncErrorWidget({
    super.key,
    required this.error,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Sizes.p16,
      children: [
        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: Sizes.p8,
            children: [
              Expanded(child: const AppTextHm('Attenzione')),
              Icon(
                Icons.error,
                color: AppColors.textError,
              ),
            ],
          ),
        ),
        const AppTextBm(
          'Si è verificato il seguente errore durante il recupero dei dati:',
        ),
        AppTextHm(error),
        Center(
          child: AppButton(
            key: const Key('retryButton'),
            label: 'Riprova',
            onPressed: () => onRetry(),
          ),
        ),
      ],
    );
  }
}
