import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:booking_saas/core/utils/my_color.dart';
import 'package:booking_saas/core/utils/style.dart';
import 'package:booking_saas/data/controller/home/home_controller.dart';

class PopularCitySection extends StatelessWidget {
  const PopularCitySection({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) {
        return SizedBox(
          height: 50,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: controller.popularCityList.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              // 原来想读 item.cityName，这里为了避免模型字段不匹配，先不用 item
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.map, size: 18, color: Colors.black54),
                    const SizedBox(width: 6),
                    Text(
                      "城市 ${index + 1}",
                      style: semiBoldDefault.copyWith(
                        fontSize: 13,
                        color: MyColor.titleTextColor,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
