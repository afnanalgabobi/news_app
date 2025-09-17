
import 'dart:ui';

import 'package:fluttertoast/fluttertoast.dart';

class ToastUtils  {

  static Future<bool?> toastMSG({required String msg, required Color backgroundColor,required Color txtColor, }) {
    return Fluttertoast.showToast(
        msg: msg,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: backgroundColor,
        textColor: txtColor,
        fontSize: 16.0
    );
  }
}
