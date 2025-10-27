import 'package:base_app/utils/constants.dart';
import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../routing/app_router.dart';
import '../../../../../shared_widgets/app_button.dart';
import '../../../../../shared_widgets/app_text.dart';
import '../../../../../shared_widgets/app_text_field.dart';
import '../../../../../shared_widgets/guard_widget.dart';
import '../../../../../utils/validators.dart';
import '../controller/user_controller.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    super.dispose();
  }

  _register() {
    if (_formKey.currentState!.validate()) {
      ref.read(userControllerProvider.notifier).register(
            email: _emailController.text,
            username: _usernameController.text,
            password: _passwordController.text,
            confirmPassword: _confirmPasswordController.text,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GuardWidget(
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: kAppHPadding),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const AppTextHm('Come on in!'),
                    gapH24,
                    AppFormField(
                      key: const Key('email_field'),
                      hint: context.loc.email,
                      keyboardType: TextInputType.emailAddress,
                      controller: _emailController,
                      style: context.textTheme.bodySmall!,
                      validator: (value) => Validators.validateEmail(value),
                    ),
                    gapH12,
                    AppFormField(
                      key: const Key('username_field'),
                      hint: context.loc.userName,
                      controller: _usernameController,
                      style: context.textTheme.bodySmall!,
                    ),
                    gapH12,
                    AppFormField(
                      key: const Key('password_field'),
                      hint: context.loc.password,
                      controller: _passwordController,
                      keyboardType: TextInputType.visiblePassword,
                      style: context.textTheme.bodySmall!,
                      validator: (value) => Validators.validatePassword(value),
                    ),
                    gapH12,
                    AppFormField(
                      key: const Key('confirm_password_field'),
                      hint: context.loc.confirmPassword,
                      controller: _confirmPasswordController,
                      keyboardType: TextInputType.visiblePassword,
                      style: context.textTheme.bodySmall!,
                      validator: (value) => Validators.validateConfirmPassword(
                        value,
                        _passwordController.text,
                      ),
                    ),
                    gapH48,
                    SizedBox(
                      width: double.infinity,
                      child: AppButton(
                        key: const Key('register_button'),
                        label: context.loc.register,
                        onPressed: _register,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        AppTextBs(context.loc.alreadyHaveAccount),
                        AppTextButton(
                          key: const Key('login_button'),
                          text: context.loc.login,
                          onPressed: () =>
                              context.goNamed(RoutesName.login.name),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
