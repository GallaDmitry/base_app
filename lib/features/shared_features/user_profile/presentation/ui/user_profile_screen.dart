import 'package:base_app/features/shared_features/auth/presentation/controller/user_controller.dart';
import 'package:base_app/routing/app_router.dart';
import 'package:base_app/shared_widgets/app_text.dart';
import 'package:base_app/utils/constants.dart';
import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../utils/theme/colors.dart';

class UserProfileScreen extends ConsumerStatefulWidget {
  const UserProfileScreen({super.key});

  @override
  ConsumerState createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends ConsumerState<UserProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userControllerProvider)!;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: kAppHPadding,
                vertical: kAppVPadding,
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: AppTextHm(context.loc.userProfile),
                  ),
                  gapH32,
                  CircleAvatar(
                    radius: Sizes.p48,
                    child: user.imageUrl != null
                        ? Image.network(user.imageUrl!)
                        : Icon(
                            Icons.person_outline,
                            size: Sizes.p32,
                            color: AppColors.textAccentLight,
                          ),
                  ),
                  gapH20,
                  AppTextBm(user.userName),
                  AppTextBm(
                    user.email,
                    color: AppColors.textAccentLight,
                  ),
                  gapH20,
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: Sizes.p12,
                  vertical: Sizes.p20,
                ),
                decoration: BoxDecoration(
                  color: context.colors.primaryContainer,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(Sizes.p32),
                    topRight: Radius.circular(Sizes.p32),
                  ),
                ),
                child: Column(
                  children: [
                    ListTile(
                      key: const Key('user_info'),
                      title: AppTextBm(context.loc.userInformation),
                      onTap: () => context.pushNamed(RoutesName.userInfo.name),
                      leading: const BgIcon(
                        icon: Icons.person_2_outlined,
                        color: Colors.blue,
                      ),
                      trailing: const Icon(Icons.chevron_right_outlined),
                    ),
                    ListTile(
                      key: const Key('change_password'),
                      title: AppTextBm(context.loc.changePassword),
                      onTap: () => context.pushNamed(RoutesName.changePwd.name),
                      leading: const BgIcon(
                        icon: Icons.lock_outline,
                        color: Colors.orange,
                      ),
                      trailing: const Icon(Icons.chevron_right_outlined),
                    ),
                    ListTile(
                      key: const Key('settings'),
                      title: AppTextBm(context.loc.settings),
                      onTap: () => context.pushNamed(RoutesName.settings.name),
                      leading: const BgIcon(
                        icon: Icons.settings_outlined,
                        color: Colors.green,
                      ),
                      trailing: const Icon(Icons.chevron_right_outlined),
                    ),
                    const Spacer(),
                    ListTile(
                      key: const Key('logout'),
                      onTap: () =>
                          ref.read(userControllerProvider.notifier).logout(),
                      title: AppTextBm(context.loc.logout),
                      leading: const BgIcon(
                        icon: Icons.logout_outlined,
                        color: Colors.red,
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
  }
}

class BgIcon extends StatelessWidget {
  final Color color;
  final IconData icon;

  const BgIcon({
    super.key,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Sizes.p8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(Sizes.p16),
      ),
      child: Icon(icon, color: color),
    );
  }
}
