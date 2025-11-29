import 'package:flutter/material.dart';
import 'package:booking_saas/core/utils/dimensions.dart';
import 'package:booking_saas/core/utils/my_color.dart';
import 'package:booking_saas/core/utils/my_strings.dart';
import 'package:booking_saas/core/utils/style.dart';

class HistoryStatusWidget extends StatelessWidget {

  final String status;

  const HistoryStatusWidget({
    super.key,
    required this.status
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: Dimensions.space7, horizontal: Dimensions.space10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: status == MyStrings.upcoming ?
            MyColor.pendingColor.withValues(alpha: .9) :
            status == MyStrings.running ?
            MyColor.colorGreen.withValues(alpha: .9) :
            status == MyStrings.canceled ?
            MyColor.colorRed.withValues(alpha: .9) : Colors.blue.withValues(alpha: .9),
            border: Border.all(
                color: status == MyStrings.upcoming ?
                MyColor.pendingColor.withValues(alpha: .9) :
                status == MyStrings.running ?
                MyColor.colorGreen.withValues(alpha: .9) :
                status == MyStrings.canceled ?
                MyColor.colorRed.withValues(alpha: .9) : Colors.blue.withValues(alpha: .9),
            )
      ),
      child: Text(
        status,
        textAlign: TextAlign.center,
        style: boldSmall.copyWith(
          color: MyColor.colorWhite
        ),
      ),
    );
  }
}
