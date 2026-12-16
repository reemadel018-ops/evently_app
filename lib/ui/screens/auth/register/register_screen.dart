import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/app_styles.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/models/my_user.dart';
import 'package:evently_app/providers/app_theme_provider.dart';
import 'package:evently_app/providers/user_provider.dart';
import 'package:evently_app/ui/common/widgets/custom_elevated_button.dart';
import 'package:evently_app/ui/common/widgets/custom_text_field.dart';
import 'package:evently_app/ui/common/widgets/dialog_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  var nameController = TextEditingController();

  var emailController = TextEditingController();

  var passwordController = TextEditingController();

  var rePasswordController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: height * 0.01,
                children: [
                  Image.asset(
                    themeProvider.isDarkMode()
                        ? AppAssets.eventlyDark
                        : AppAssets.eventlyLight,
                  ),
                  Text(
                    AppLocalizations.of(context)!.create_your_account,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  CustomTextField(
                    filled: true,
                    filledColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!.please_enter_name,
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    prefixIcon: Icon(
                      Icons.person_2_outlined,
                      color: AppColors.lightGreyColor,
                      size: 25,
                    ),
                    controller: nameController,
                    validator: (text) {
                      //todo: validation
                      if (text == null || text.trim().isEmpty) {
                        return AppLocalizations.of(context)!.please_enter_name;
                      }
                      return null;
                    },
                  ),

                  CustomTextField(
                    filled: true,
                    filledColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!.please_enter_email,
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    prefixIcon: Icon(
                      Icons.email_outlined,
                      color: AppColors.lightGreyColor,
                      size: 25,
                    ),
                    keyboardType: TextInputType.emailAddress,
                    controller: emailController,
                    validator: (text) {
                      //todo: validation
                      if (text == null || text.trim().isEmpty) {
                        return AppLocalizations.of(context)!.please_enter_email;
                      }
                      final bool emailValid = RegExp(
                        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                      ).hasMatch(text);

                      if (!emailValid) {
                        return AppLocalizations.of(context)!
                            .please_enter_valid_email;
                      }
                      return null;
                    },
                  ),
                  CustomTextField(
                    filled: true,
                    filledColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!
                        .please_enter_password,
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    prefixIcon: Icon(
                      Icons.lock_outline_rounded,
                      color: AppColors.lightGreyColor,
                      size: 25,
                    ),
                    suffixIcon: Icon(
                      Icons.visibility_off_outlined,
                      color: AppColors.lightGreyColor,
                      size: 25,
                    ),
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: true,
                    controller: passwordController,
                    validator: (text) {
                      //todo: validation
                      if (text == null || text.trim().isEmpty) {
                        return AppLocalizations.of(context)!
                            .please_enter_password;
                      }
                      if (text.length < 6) {
                        return AppLocalizations.of(context)!
                            .password_validation;
                      }
                      return null;
                    },
                  ),
                  CustomTextField(
                    filled: true,
                    filledColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!
                        .please_enter_rePassword,
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    prefixIcon: Icon(
                      Icons.lock_outline_rounded,
                      color: AppColors.lightGreyColor,
                      size: 25,
                    ),
                    suffixIcon: Icon(
                      Icons.visibility_off_outlined,
                      color: AppColors.lightGreyColor,
                      size: 25,
                    ),
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: true,
                    controller: rePasswordController,
                    validator: (text) {
                      //todo: validation
                      if (text == null || text.trim().isEmpty) {
                        return AppLocalizations.of(context)!
                            .please_enter_rePassword;
                      }
                      if (text != passwordController.text) {
                        return AppLocalizations.of(context)!
                            .re_password_validation;
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: height * 0.02),
                  CustomElevatedButton(
                    onPressed: () {
                      //todo: signUp
                      register();
                    },
                    verticalPadding: height * 0.01,
                    child: Text(
                      AppLocalizations.of(context)!.sign_up,
                      style: AppStyles.medium18White,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.already_have_account,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          AppLocalizations.of(context)!.login,
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: Theme.of(context).primaryColor,
                                decorationThickness: 2,
                              ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          thickness: 2,
                          color: Theme.of(context).dividerColor,
                          indent: width * 0.02,
                          endIndent: width * 0.04,
                        ),
                      ),
                      Text(
                        AppLocalizations.of(context)!.or,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      Expanded(
                        child: Divider(
                          thickness: 2,
                          color: Theme.of(context).dividerColor,
                          indent: width * 0.04,
                          endIndent: width * 0.02,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.01),
                  CustomElevatedButton(
                    onPressed: () {
                      signUpWithGoogle();
                    },
                    backgroundColor: Theme.of(context).highlightColor,
                    borderColor: Theme.of(context).dividerColor,
                    verticalPadding: height * 0.02,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: width * 0.04,
                      children: [
                        Image.asset(AppAssets.googleLogoImage),
                        Text(
                          AppLocalizations.of(context)!.sign_up_with_google,
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void register() async {
    if (formKey.currentState?.validate() == true) {
      //todo: register
      try {
        //todo: show loading
        DialogUtils.showLoading(context: context, loadingMessage: 'Waiting...');

        final credential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
              email: emailController.text,
              password: passwordController.text,
            );
        MyUser myUser = MyUser(
          id: credential.user?.uid ?? '',
          name: nameController.text,
          email: emailController.text,
        );

        //todo: save user in provider
        UserProvider userProvider = Provider.of<UserProvider>(
          context,
          listen: false,
        );
        userProvider.updateUser(myUser);

        await FirebaseUtils.addUserInFireStore(myUser);
        //todo: hide loading
        DialogUtils.hideLoading(context: context);
        //todo: show message
        DialogUtils.showMessage(
          context: context,
          message: 'Register successfully',
          title: 'Success',
          posActionName: 'Ok',
          onPosAction: () {
            Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
          },
        );
      } on FirebaseAuthException catch (e) {
        //todo: hide loading
        DialogUtils.hideLoading(context: context);
        if (e.code == 'weak-password') {
          //todo: show message
          DialogUtils.showMessage(
            context: context,
            message: 'The password provided is too weak.',
            title: 'Error',
            posActionName: 'Ok',
          );
        } else if (e.code == 'email-already-in-use') {
          //todo: show message
          DialogUtils.showMessage(
            context: context,
            message: 'The account already exists for that email.',
            title: 'Error',
            posActionName: 'Ok',
          );
        } else if (e.code == 'network-request-failed') {
          //todo: show message
          DialogUtils.showMessage(
            context: context,
            message: 'No Internet connection.',
            title: 'Error',
            posActionName: 'Ok',
          );
        } else {
          DialogUtils.showMessage(
            context: context,
            message: e.message ?? e.code,
            title: 'Error',
            posActionName: 'Ok',
          );
        }
      } catch (e) {
        //todo: hide loading
        DialogUtils.hideLoading(context: context);
        //todo: show message
        DialogUtils.showMessage(
          context: context,
          message: e.toString(),
          title: 'Error',
          posActionName: 'Ok',
        );
      }
    }
  }

  void signUpWithGoogle() async {
    try {
      DialogUtils.showLoading(context: context, loadingMessage: 'Waiting...');
      var user = await FirebaseUtils.signInWithGoogle();

      if (user == null) {
        DialogUtils.hideLoading(context: context);
        return;
      }

      Provider.of<UserProvider>(context, listen: false).updateUser(user);

      DialogUtils.hideLoading(context: context);
      DialogUtils.showMessage(
        context: context,
        message: 'Register successfully',
        title: 'Success',
        posActionName: 'Ok',
        onPosAction: () {
          Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
        },
      );
    } on FirebaseAuthException catch (e) {
      DialogUtils.hideLoading(context: context);
      DialogUtils.showMessage(
        context: context,
        message: e.code == 'network-request-failed'
            ? 'No Internet connection.'
            : (e.message ?? e.code),
        title: 'Error',
        posActionName: 'Ok',
      );
    } catch (e) {
      DialogUtils.hideLoading(context: context);
      DialogUtils.showMessage(
        context: context,
        message: e.toString(),
        title: 'Error',
        posActionName: 'Ok',
      );
    }
  }
}