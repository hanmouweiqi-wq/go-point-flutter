import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:booking_saas/core/utils/my_color.dart';
import 'package:booking_saas/core/utils/my_strings.dart';

class CustomLoader extends StatelessWidget {

  final bool isFullScreen;
  final bool isPagination;
  final double strokeWidth;
  final Color loaderColor;

  const CustomLoader({
    super.key,
    this.isFullScreen = false,
    this.isPagination = false,
    this.strokeWidth = 1,
    this.loaderColor = MyColor.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return isFullScreen ? SizedBox(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: Center(
          child: SpinKitThreeBounce(
            color: loaderColor,
            size: 20.0,
          )
      ),
    ):
    isPagination?Center(child: SpinKitThreeBounce(
      color: loaderColor,
      size: 20.0,
    )): Center(
        child: Container(
          width: 110,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
              color: MyColor.primaryColor.withValues(alpha: .3),
            borderRadius: BorderRadius.circular(8)
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SpinKitFadingCircle(
                color: MyColor.colorBlack,
                size: 30,
              ),
              const SizedBox(height: 10),
              Text(MyStrings.loading.tr)
            ],
          ),
        )
    );
  }
}
