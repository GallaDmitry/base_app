import 'package:base_app/shared_widgets/app_text.dart';
import 'package:base_app/utils/extensions/build_context.dart';
import 'package:base_app/utils/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../routing/app_router.dart';
import '../../../../../shared_widgets/app_button.dart';
import '../../../../../shared_widgets/app_text_field.dart';
import '../../../../../shared_widgets/guard_widget.dart';
import '../../../../../utils/constants.dart';
import '../../../../../utils/validators.dart';
import '../../repository/auth_repository.dart';
import '../controller/user_controller.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusScopeNode _focusScopeNode = FocusScopeNode();
  final _formKey = GlobalKey<FormState>();
  bool _rememberMe = true;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    final credentials = ref.read(credentialsProvider).requireValue;
    if (credentials.isNotEmpty) {
      if (credentials[0].isNotEmpty) {
        _emailController.text = credentials[0];
      }
      if (credentials[1].isNotEmpty) {
        _passwordController.text = credentials[1];
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  _login() {
    if (_formKey.currentState!.validate()) {
      _focusScopeNode.unfocus();
      ref.read(userControllerProvider.notifier).login(
            username: _emailController.text,
            password: _passwordController.text,
            remember: _rememberMe,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GuardWidget(
      child: GestureDetector(
        onTap: () => _focusScopeNode.unfocus(),
        child: Scaffold(
          body: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: kAppHPadding),
                child: FocusScope(
                  node: _focusScopeNode,
                  autofocus: false,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const AppTextHm('Welcome back!'),
                        gapH24,
                        AppFormField(
                          key: const Key('email_field'),
                          hint: context.loc.email,
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          style: context.textTheme.bodySmall!,
                          validator: (value) => Validators.validateEmail(value),
                        ),
                        gapH12,
                        Stack(
                          children: [
                            AppFormField(
                              key: const Key('password_field'),
                              hint: context.loc.password,
                              controller: _passwordController,
                              keyboardType: TextInputType.visiblePassword,
                              obscureText: _obscurePassword,
                              maxLength: 20,
                              style: context.textTheme.bodySmall!,
                              validator: (value) =>
                                  Validators.validatePassword(value),
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: IconButton(
                                key: const Key('password_visibility_button'),
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: AppColors.textAccentLight,
                                ),
                                onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Checkbox(
                                  key: const Key('remember_me_checkbox'),
                                  value: _rememberMe,
                                  visualDensity: VisualDensity.compact,
                                  onChanged: (value) =>
                                      setState(() => _rememberMe = value!),
                                ),
                                AppTextBs(context.loc.rememberMe),
                              ],
                            ),
                            AppTextButton(
                              key: const Key('forgot_pwd_button'),
                              text: context.loc.forgotPassword,
                              onPressed: () => context
                                  .pushNamed(RoutesName.forgotPassword.name),
                            ),
                          ],
                        ),
                        gapH48,
                        SizedBox(
                          width: double.infinity,
                          child: AppButton(
                            key: const Key('login_button'),
                            label: context.loc.login,
                            onPressed: _login,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            AppTextBs(context.loc.noAccount),
                            AppTextButton(
                              key: const Key('register_button'),
                              text: context.loc.register,
                              onPressed: () =>
                                  context.goNamed(RoutesName.register.name),
                            ),
                          ],
                        ),
                        AppTextButton(
                          key: const Key('guest_button'),
                          text: context.loc.guestLogin,
                          color: AppColors.textAccentLight,
                          onPressed: () => ref
                              .read(userControllerProvider.notifier)
                              .guestLogin(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
