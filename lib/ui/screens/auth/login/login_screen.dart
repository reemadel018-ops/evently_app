import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_theme.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/app_theme_provider.dart';
import 'package:evently_app/ui/common/widgets/custom_text_field.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var formKey = GlobalKey<FormState>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.04),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: height * 0.02,
              children: [
                Image.asset(
                  themeProvider.isDarkMode()
                      ? AppAssets.eventlyDark
                      : AppAssets.eventlyLight,
                ),
                Text(
                  AppLocalizations.of(context)!.login_to_your_account,
                  style: Theme.of(context).textTheme.headlineSmall,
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
                  },
                ),
                CustomTextField(
                  filled: true,
                  filledColor: Theme.of(context).highlightColor,
                  hintText: AppLocalizations.of(context)!.please_enter_password,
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
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(onPressed: (){
                      //todo: navigate to forget password screen
                    }, 
                    child: Text('${AppLocalizations.of(context)!.forget_password} ?',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      decoration:TextDecoration.underline ,
                      decorationColor: Theme.of(context).primaryColor),
                      )
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
