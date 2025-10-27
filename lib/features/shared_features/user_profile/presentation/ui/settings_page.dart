import 'package:base_app/features/shared_features/user_profile/presentation/controller/settings_controller.dart';
import 'package:base_app/l10n/L10n.dart';
import 'package:base_app/shared_widgets/app_container.dart';
import 'package:base_app/shared_widgets/app_dialog.dart';
import 'package:base_app/shared_widgets/app_menu_item.dart';
import 'package:base_app/shared_widgets/app_subscreen.dart';
import 'package:base_app/shared_widgets/app_text.dart';
import 'package:base_app/utils/constants.dart';
import 'package:base_app/utils/extensions/build_context.dart';
import 'package:base_app/utils/helpers/app_version_provider.dart';
import 'package:base_app/utils/helpers/show_app_dialog.dart';
import 'package:base_app/utils/in_app_review.dart';
import 'package:base_app/utils/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../env/env.dart';
import '../../../auth/application/auth_service.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsControllerProvider);
    final appVersion = ref.watch(appVersionProvider).requireValue;
    final isLoggedIn = ref.watch(isLoggedInProvider);

    return SubScreen(
      backButtonLabel: isLoggedIn ? context.loc.back : null,
      pageTitle: context.loc.settings,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTextBs(context.loc.general),
          gapH12,
          AppColumnContainer(
            children: [
              AppMenuItem(
                label: context.loc.language,
                endWidget: PopupMenuButton(
                  key: const Key('recipe_menu'),
                  color: context.colors.primaryContainer,
                  icon: Transform.rotate(
                    angle: 1.5708,
                    child: Icon(
                      Icons.chevron_right_outlined,
                      color: AppColors.textAccentLight,
                    ),
                  ),
                  onSelected: (value) =>
                      ref.read(settingsControllerProvider.notifier).setState(
                            settings.copyWith(locale: value),
                          ),
                  itemBuilder: (context) {
                    return List.generate(
                      L10n.all.length,
                      (index) {
                        final language = L10n.all[index];
                        return PopupMenuItem(
                          key: Key(language.languageCode),
                          value: language.languageCode,
                          child: AppTextBs(language.languageCode),
                        );
                      },
                    );
                  },
                ),
              ),
              AppMenuItem(
                label: context.loc.darkMode,
                endWidget: Switch(
                  value: settings.isDarkMode ?? false,
                  onChanged: (value) =>
                      ref.read(settingsControllerProvider.notifier).setState(
                            settings.copyWith(isDarkMode: value),
                          ),
                ),
              ),
            ],
          ),

          ///Support
          gapH32,
          AppTextBs(context.loc.support),
          gapH12,
          AppColumnContainer(
            children: [
              AppMenuItem(
                label: context.loc.contactUs,
                onTap: () =>
                    showErrorDialog(context, error: 'Adapt to your needs'),
              ),
              AppMenuItem(
                label: context.loc.reportIssue,
                onTap: () =>
                    showErrorDialog(context, error: 'Adapt to your needs'),
              ),
              AppMenuItem(
                label: context.loc.rateApp,
                onTap: () => showAppDialog(
                  context,
                  ActionDialog(
                    title: 'Testing',
                    description: 'Modifica .env con il tuo storeID',
                    positiveButton: 'Testa inAppReview',
                    positiveCallback: () async {
                      await ref
                          .read(inAppReviewProvider)
                          .openStoreListing(appStoreId: Env.appStoreId);
                    },
                  ),
                ),
              ),
            ],
          ),

          ///About
          gapH32,
          AppTextBs(context.loc.about),
          gapH12,
          AppColumnContainer(
            children: [
              AppMenuItem(
                label: context.loc.termsOfService,
                onTap: () =>
                    showErrorDialog(context, error: 'Adapt to your needs'),
              ),
              AppMenuItem(
                label: context.loc.privacyPolicy,
                onTap: () =>
                    showErrorDialog(context, error: 'Adapt to your needs'),
              ),
              AppMenuItem(
                label: context.loc.appVersion,
                endWidget: Text(
                  appVersion,
                  style: context.textTheme.bodySmall!.copyWith(
                    color: AppColors.textAccentLight,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
