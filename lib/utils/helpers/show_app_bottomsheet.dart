import 'dart:ui';
import 'package:base_app/shared_widgets/app_icon.dart';
import 'package:base_app/shared_widgets/app_text.dart';
import 'package:base_app/utils/constants.dart';
import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';

Future<void> showAppBottomSheet(
  BuildContext context,
  Widget widget, {
  required String title,
  Widget? actionWidget,
}) {
  return showModalBottomSheet(
    elevation: 10,
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    useRootNavigator: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(Sizes.p16),
        topRight: Radius.circular(Sizes.p16),
      ),
    ),
    builder: (context) => ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(Sizes.p16),
        topRight: Radius.circular(Sizes.p16),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 5,
          sigmaY: 5,
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            color: context.themeColors.bottomSheetBackground,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: Sizes.p12,
                  vertical: Sizes.p8,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: Sizes.p8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: AppTextHm(title)),
                          BgIcon(
                            key: const Key('closeBottomSheet'),
                            iconName: IconNames.arrowDown,
                            onTap: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height * 0.85,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: Sizes.p8),
                        child: widget,
                      ),
                    ),
                    gapH16,
                  ],
                ),
              ),
              if (actionWidget != null)
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: Sizes.p24,
                    left: Sizes.p12,
                    right: Sizes.p12,
                  ),
                  child: actionWidget,
                ),
            ],
          ),
        ),
      ),
    ),
  );
}
