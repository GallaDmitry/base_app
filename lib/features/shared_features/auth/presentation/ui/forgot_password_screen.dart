import 'package:base_app/shared_widgets/app_subscreen.dart';
import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../shared_widgets/app_button.dart';
import '../../../../../shared_widgets/app_text.dart';
import '../../../../../shared_widgets/app_text_field.dart';
import '../../../../../shared_widgets/guard_widget.dart';
import '../../../../../utils/constants.dart';
import '../../../../../utils/validators.dart';
import '../../repository/auth_repository.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  _sendResetPwdEmail() {
    if (_formKey.currentState!.validate()) {
      ref
          .read(authRepositoryProvider)
          .resetPassword(email: _emailController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GuardWidget(
      child: SubScreen(
        backButtonLabel: context.loc.back,
        pageTitle: context.loc.forgotPassword,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppTextBs(
                  'Enter your email address and we will send you a link to reset your password.'),
              gapH24,
              AppFormField(
                key: const Key('email_field'),
                hint: context.loc.email,
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                style: context.textTheme.bodySmall!,
                validator: (value) => Validators.validateEmail(value),
              ),
              gapH48,
              SizedBox(
                width: double.infinity,
                child: AppButton(
                  key: const Key('reset_pwd_button'),
                  label: context.loc.resetPassword,
                  onPressed: _sendResetPwdEmail,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
