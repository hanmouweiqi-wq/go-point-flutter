import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:booking_saas/core/helper/string_format_helper.dart';
import 'package:booking_saas/core/utils/my_color.dart';
import 'package:booking_saas/core/utils/my_strings.dart';
import 'package:toastification/toastification.dart';

class CustomSnackBar {
  static error({required List<String> errorList, int duration = 5}) {
    String message = '';
    if (errorList.isEmpty) {
      message = MyStrings.somethingWentWrong.tr;
    } else {
      for (var element in errorList) {
        String tempMessage = element.tr;
        message = message.isEmpty ? tempMessage : "$message\n$tempMessage";
      }
    }
    message = Converter.removeQuotationAndSpecialCharacterFromString(message);
    toastification.show(
      context: Get.context,
      type: ToastificationType.error,
      style: ToastificationStyle.fillColored,
      title: Text(message, maxLines: 10, style: Get.theme.textTheme.bodyMedium?.copyWith(color: MyColor.colorWhite)),
      alignment: Alignment.topCenter,
      foregroundColor: MyColor.colorWhite,
      primaryColor: MyColor.redCancelTextColor,
      showProgressBar: false,
      autoCloseDuration: Duration(seconds: duration),
      borderRadius: BorderRadius.circular(12.0),
      applyBlurEffect: false,
    );
  }

  static success({required List<String> successList, int duration = 5}) {
    String message = '';
    if (successList.isEmpty) {
      message = MyStrings.somethingWentWrong.tr;
    } else {
      for (var element in successList) {
        String tempMessage = element.tr;
        message = message.isEmpty ? tempMessage : "$message\n$tempMessage";
      }
    }
    message = Converter.removeQuotationAndSpecialCharacterFromString(message);
    toastification.show(
      context: Get.context,
      type: ToastificationType.success,
      style: ToastificationStyle.fillColored,
      title: Text(message, maxLines: 10, style: Get.theme.textTheme.bodyMedium?.copyWith(color: MyColor.colorWhite)),
      alignment: Alignment.topCenter,
      foregroundColor: MyColor.colorWhite,
      primaryColor: MyColor.greenSuccessColor,
      showProgressBar: false,
      autoCloseDuration: Duration(seconds: duration),
      borderRadius: BorderRadius.circular(12.0),
      applyBlurEffect: false,
    );
  }
}
