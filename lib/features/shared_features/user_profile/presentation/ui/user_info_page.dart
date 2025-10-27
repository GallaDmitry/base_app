import 'dart:io';

import 'package:base_app/utils/extensions/build_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../shared_widgets/app_button.dart';
import '../../../../../shared_widgets/app_dialog.dart';
import '../../../../../shared_widgets/app_subscreen.dart';
import '../../../../../shared_widgets/app_text.dart';
import '../../../../../shared_widgets/app_text_field.dart';
import '../../../../../shared_widgets/guard_widget.dart';
import '../../../../../utils/constants.dart';
import '../../../../../utils/helpers/show_app_dialog.dart';
import '../../../../../utils/theme/colors.dart';
import '../../../../../utils/validators.dart';
import '../../../auth/presentation/controller/user_controller.dart';
import '../../repository/user_repository.dart';

class UserInfoPage extends ConsumerStatefulWidget {
  const UserInfoPage({super.key});

  @override
  ConsumerState createState() => _UserInfoPageState();
}

class _UserInfoPageState extends ConsumerState<UserInfoPage> {
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final picker = ImagePicker();

  bool didChange = false;
  File? _image;

  @override
  void initState() {
    super.initState();
    final user = ref.read(userControllerProvider)!;
    _userNameController.text = user.userName;
    _emailController.text = user.email;

    _userNameController.addListener(() {
      _checkChange(_userNameController.text, user.userName);
    });

    _emailController.addListener(() {
      _checkChange(_emailController.text, user.email);
    });
  }

  Future<void> _pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  _checkChange(txt1, txt2) {
    if (txt1 != txt2) {
      setState(() {
        didChange = true;
      });
    } else {
      setState(() {
        didChange = false;
      });
    }
  }

  @override
  void dispose() {
    _userNameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  _saveChanges() {
    if (_formKey.currentState!.validate()) {
      ref.read(userRepositoryProvider).updateUserInfo(
            id: ref.read(userControllerProvider)!.id,
            email: _emailController.text,
            username: _userNameController.text,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userControllerProvider)!;
    return GuardWidget(
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SubScreen(
          backButtonLabel: context.loc.back,
          pageTitle: context.loc.userInformation,
          child: Column(
            children: [
              gapH12,
              InkWell(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: _pickImage,
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: Sizes.p32,
                      child: user.imageUrl != null
                          ? Image.network(user.imageUrl!)
                          : const Icon(Icons.person),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(Sizes.p4),
                        decoration: BoxDecoration(
                          color: context.colors.primaryContainer,
                          shape: BoxShape.circle,
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.edit_outlined,
                          color: AppColors.textAccentLight,
                          size: Sizes.p16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              gapH32,
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppFormField(
                      key: const Key('user_name_field'),
                      hint: context.loc.userName,
                      controller: _userNameController,
                      keyboardType: TextInputType.visiblePassword,
                      style: context.textTheme.bodySmall!,
                      validator: (value) => Validators.notEmpty(value),
                    ),
                    gapH12,
                    AppFormField(
                      key: const Key('email_field'),
                      hint: context.loc.email,
                      controller: _emailController,
                      keyboardType: TextInputType.visiblePassword,
                      style: context.textTheme.bodySmall!,
                      validator: (value) => Validators.validateEmail(value),
                    ),
                    gapH24,
                    Align(
                      alignment: Alignment.bottomRight,
                      child: AppTextButton(
                        key: const Key('delete_account_button'),
                        text: context.loc.deleteAccount,
                        color: context.colors.error,
                        onPressed: () => showAppDialog(
                          context,
                          ActionDialog(
                            title: context.loc.confirmDeleteAccountTitle,
                            description: context.loc.confirmDeleteAccount,
                            positiveCallback: () => ref
                                .read(userRepositoryProvider)
                                .deleteUserProfile(id: user.id),
                          ),
                        ),
                      ),
                    ),
                    gapH48,
                    Visibility(
                      visible: didChange,
                      child: SizedBox(
                        width: double.infinity,
                        child: AppButton(
                          key: const Key('save_button'),
                          label: context.loc.save,
                          onPressed: _saveChanges,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
