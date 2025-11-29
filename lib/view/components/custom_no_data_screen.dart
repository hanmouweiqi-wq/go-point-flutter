import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:booking_saas/core/utils/my_images.dart';
import 'package:booking_saas/core/utils/my_strings.dart';
import 'package:booking_saas/core/utils/style.dart';


class CustomNoDataScreen extends StatelessWidget {

  final String title;
  final String subtitle;

  const CustomNoDataScreen({
    super.key,
    this.title = MyStrings.noDataFound,
    this.subtitle = ''

  });


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SizedBox(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(MyImages.noData,width: size.height * .17,height:size.height * .17,),
            const SizedBox(height: 20),
            Text(title.tr, style: semiBoldExtraLarge,textAlign: TextAlign.center),
            const SizedBox(height: 10),
            Text(subtitle.tr,style: semiBoldLarge),
            // SizedBox(height: context.height* .2,)
          ],
        ),
      ),
    );
  }
}
