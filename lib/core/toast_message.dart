import 'dart:ui';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:mis/core/theme/app_colors.dart';

showErrorToast({required String message, bool showForLongTime = false}) {
  Fluttertoast.cancel();
  Fluttertoast.showToast(
    msg: message,
    toastLength: showForLongTime ? Toast.LENGTH_LONG : Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    timeInSecForIosWeb: showForLongTime ? 3 : 1,
    backgroundColor: AppColors.redColor,
    textColor: AppColors.white,
    fontSize: 15,
  );
}

showSuccessToast({required String message, bool showForLongTime = false}) {
  Fluttertoast.cancel();
  Fluttertoast.showToast(
    msg: message,
    toastLength: showForLongTime ? Toast.LENGTH_LONG : Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    timeInSecForIosWeb: 1,
    backgroundColor: Color(0xFF009758),
    textColor: AppColors.white,
    fontSize: 15,
  );
}
