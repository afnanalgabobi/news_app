
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_txt_style.dart';

class DialogUtils {
  static void showLoading({
    required BuildContext context,
    required String loadingTxt,
  }) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(color: AppColors.primaryColor),
            Text(loadingTxt, style: AppTxtStyle.medium16Primary),
          ],
        ),
      ),
    );
  }

  static void hideLoading({required BuildContext context}) {
    Navigator.pop(context);
  }

  static void showMSG({
    required BuildContext context,
    required String msg,
    String? title,
    String? positiveActiveName,
    Function? positiveActiveActin,
    String? negativeActiveName,
    Function? negativeActiveActin,
  }) {
    List<Widget> actions = [];
    if (positiveActiveName != null) {
      actions.add(
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            positiveActiveActin?.call();
          },
          child: Text(positiveActiveName),
        ),
      );
    }
      if (negativeActiveName != null) {
        actions.add(
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              negativeActiveActin?.call();
            },
            child: Text(negativeActiveName),
          ),
        );
      }

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title ?? ''),
        content: Text(msg, style: AppTxtStyle.medium16Primary),
        actions: actions,
      ),
    );
  }
}
