import 'dart:ffi';

import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_styles.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:material_ui/material_ui.dart';

class DialogUtils {
  static void showLoading({
    required BuildContext context,
    required String loadingMessage,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: context.width * 0.04,
          children: [
            CircularProgressIndicator(color: AppColors.mainLightColor),
            Text(loadingMessage, style: AppStyles.medium16MainDarkColor),
          ],
        ),
      ),
    );
  }

  static void hideLoading({required BuildContext context}) {
    Navigator.pop(context);
  }

  static void showMessage({
    required BuildContext context,
    required String message,
    String title = '',
    String? posActionName,
    VoidCallback? onPosAction,
    String? negActionName,
    VoidCallback? onNegAction,
  }) {
    List<Widget> actions = [];
    if (posActionName != null) {
      actions.add(
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onPosAction?.call();
          },
          child: Text(posActionName, style: AppStyles.medium18MainDarkColor),
        ),
      );
    }
    if (negActionName != null) {
      actions.add(
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onNegAction?.call();
          },
          child: Text(negActionName, style: AppStyles.medium18MainDarkColor),
        ),
      );
    }
    showDialog(
      context: context,
      // barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Text(message, style: AppStyles.semi24MainLightColor),
        title: Text(title, style: AppStyles.medium18MainLightColor),
        actions: actions,
      ),
    );
  }
}
