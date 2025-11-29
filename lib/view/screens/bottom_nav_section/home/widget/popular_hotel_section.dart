import 'package:flutter/material.dart';
import 'package:booking_saas/core/utils/my_color.dart';
import 'package:booking_saas/core/utils/style.dart';
import 'package:booking_saas/view/components/custom_cash_image/custom_cash_network_image.dart';
import 'package:booking_saas/data/controller/home/home_controller.dart';

class PopularHotelSection extends StatelessWidget {
  final HomeController controller;
  const PopularHotelSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemCount: controller.popularHotelList.length,
        itemBuilder: (context, index) {
          final item = controller.popularHotelList[index];

          return Container(
            width: 250,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 110,
                  width: double.infinity,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: CustomCashNetworkImage(
                      // 同上，这里只是防止空字段引起崩溃，之后可以改成真实图片字段
                      imageUrl: item.toString(),
                    ),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "GoPoint #${index + 1}",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: semiBoldDefault.copyWith(
                          fontSize: 15,
                          color: MyColor.titleTextColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.location_on,
                              size: 14, color: Colors.grey),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              "城市待设置",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: regularDefault.copyWith(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
