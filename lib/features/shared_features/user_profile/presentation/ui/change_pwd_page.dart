import 'package:base_app/utils/constants.dart';
import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../shared_widgets/app_button.dart';
import '../../../../../shared_widgets/app_subscreen.dart';
import '../../../../../shared_widgets/app_text.dart';
import '../../../../../shared_widgets/app_text_field.dart';
import '../../../../../shared_widgets/guard_widget.dart';
import '../../../../../utils/validators.dart';
import '../../repository/user_repository.dart';

class ChangePwdPage extends ConsumerStatefulWidget {
  const ChangePwdPage({super.key});

  @override
  ConsumerState createState() => _ChangePwdPageState();
}

class _ChangePwdPageState extends ConsumerState<ChangePwdPage> {
  final TextEditingController _pwdController = TextEditingController();
  final TextEditingController _confirmPwdController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _pwdController.dispose();
    _confirmPwdController.dispose();
    super.dispose();
  }

  _changePwd() {
    if (_formKey.currentState!.validate()) {
      ref.read(userRepositoryProvider).changePassword(
            password: _pwdController.text,
            confirmPassword: _confirmPwdController.text,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GuardWidget(
      child: SubScreen(
        backButtonLabel: context.loc.back,
        pageTitle: context.loc.changePassword,
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextBs(context.loc.chooseNewPassword),
              gapH24,
              AppFormField(
                key: const Key('pwd_field'),
                hint: context.loc.password,
                controller: _pwdController,
                keyboardType: TextInputType.visiblePassword,
                style: context.textTheme.bodySmall!,
                validator: (value) => Validators.validatePassword(value),
              ),
              gapH12,
              AppFormField(
                key: const Key('confirm_pwd_field'),
                hint: context.loc.confirmPassword,
                controller: _confirmPwdController,
                keyboardType: TextInputType.visiblePassword,
                style: context.textTheme.bodySmall!,
                validator: (value) => Validators.validateConfirmPassword(
                  value,
                  _pwdController.text,
                ),
              ),
              gapH48,
              SizedBox(
                width: double.infinity,
                child: AppButton(
                  key: const Key('change_pwd_button'),
                  label: context.loc.confirm,
                  onPressed: _changePwd,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
