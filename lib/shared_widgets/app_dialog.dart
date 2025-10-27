import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import '../utils/constants.dart';
import 'package:base_app/shared_widgets/app_separator.dart';
import 'package:base_app/shared_widgets/app_text.dart';

class AppDialog extends StatelessWidget {
  final String title;
  final String? positiveButton;
  final Function positiveCallback;
  final Function? negativeCallback;
  final String? negativeButton;
  final Widget body;
  final Color? backgroundColor;

  const AppDialog({
    super.key,
    required this.title,
    required this.body,
    required this.positiveCallback,
    this.negativeCallback,
    this.positiveButton,
    this.negativeButton,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Spacer(),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Breakpoint.tablet),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SizedBox(
                width: constraints.maxWidth,
                child: Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(Sizes.p12),
                  ),
                  insetPadding: const EdgeInsets.all(12),
                  elevation: 5,
                  backgroundColor: context.colors.surface,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: SizedBox(
                          width: constraints.maxWidth - 40,
                          child: AppTextHm(title),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: body,
                      ),

                      ///ALERT BUTTONS
                      Visibility(
                        visible:
                        positiveButton != null || negativeButton != null,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: Sizes.p20,
                            vertical: Sizes.p8,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Visibility(
                                visible: negativeButton != null,
                                child: AppTextButton(
                                  key: const Key('negativeAlertBtn'),
                                  text: negativeButton ?? "",
                                  color: context.colors.onSurface,
                                  onPressed: () {
                                    if (negativeCallback != null) {
                                      negativeCallback!();
                                    }
                                    Navigator.pop(context);
                                  },
                                ),
                              ),
                              Visibility(
                                visible: negativeButton != null,
                                child: const Separator(
                                  width: 1,
                                  height: 20,
                                  padding: 0,
                                ),
                              ),
                              Visibility(
                                visible: positiveButton != null,
                                child: Flexible(
                                  child: TextButton(
                                    key: const Key('positiveAlertBtn'),
                                    onPressed: () => positiveCallback(),
                                    child: AppTextHm(
                                      positiveButton ?? '',
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class GeneralErrorDialog extends StatelessWidget {
  final String error;
  final String? title;

  const GeneralErrorDialog({
    super.key,
    required this.error,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: title ?? 'Errore',
      body: AppTextBs(error),
      positiveCallback: () => Navigator.pop(context),
      positiveButton: 'OK',
    );
  }
}

class ActionDialog extends StatelessWidget {
  final String title;
  final String description;
  final String? positiveButton;
  final Function positiveCallback;

  const ActionDialog({
    super.key,
    required this.title,
    required this.description,
    required this.positiveCallback,
    this.positiveButton,
  });

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: title,
      body: AppTextBs(description),
      positiveCallback: () {
        positiveCallback();
        Navigator.pop(context);
      },
      positiveButton: positiveButton ?? 'Conferma',
      negativeButton: 'Annulla',
    );
  }
}
