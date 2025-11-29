import 'package:booking_saas/core/route/route.dart';
import 'package:booking_saas/core/utils/dimensions.dart';
import 'package:booking_saas/core/utils/my_color.dart';
import 'package:booking_saas/core/utils/my_images.dart';
import 'package:booking_saas/core/utils/my_strings.dart';
import 'package:booking_saas/core/utils/style.dart';
import 'package:booking_saas/core/utils/util.dart';
import 'package:booking_saas/data/controller/home/home_controller.dart';
import 'package:booking_saas/data/repo/home/home_repo.dart';
import 'package:booking_saas/data/services/api_service.dart';
import 'package:booking_saas/view/components/custom_loader/custom_loader.dart';
import 'package:booking_saas/view/components/will_pop_widget.dart';
import 'package:booking_saas/view/screens/bottom_nav_section/home/widget/featuren_hotel_section.dart';
import 'package:booking_saas/view/screens/bottom_nav_section/home/widget/popular_city_section.dart';
import 'package:booking_saas/view/screens/bottom_nav_section/home/widget/popular_hotel_section.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/controller/filter/filter_controller.dart';
import '../../../../data/controller/search_result/search_result_controller.dart';
import '../../../../data/repo/filter_pram/filter_pram_repo.dart';
import '../../../../data/repo/search_result/search_repo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    MyUtils.allScreen();

    Get.put(ApiClient(sharedPreferences: Get.find()));
    Get.put(HomeRepo(apiClient: Get.find()));
    final controller =
        Get.put(HomeController(homeRepo: Get.find()), permanent: true);

    Get.put(SearchRepo(apiClient: Get.find()));
    Get.put(FilterPramRepo(apiClient: Get.find()));
    Get.put(FilterController(filterPramRepo: Get.find()));
    Get.put(SearchResultController(searchRepo: Get.find()));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return WillPopWidget(
      nextRoute: "",
      child: GetBuilder<HomeController>(
        builder: (controller) {
          if (controller.isLoading) {
            return const Scaffold(
              backgroundColor: MyColor.bgColor2,
              body: Center(
                child: CustomLoader(),
              ),
            );
          }

          return Scaffold(
            extendBody: true,
            backgroundColor: MyColor.bgColor2,
            body: SafeArea(
              child: RefreshIndicator(
                color: MyColor.primaryColor,
                onRefresh: () async {
                  controller.loadData(isPullRefresh: true);
                },
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 顶部头像 + 欢迎语 + 通知
                      Container(
                        padding: const EdgeInsets.only(
                            top: 20, left: 16, right: 16, bottom: 16),
                        color: MyColor.bgColor2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      Get.toNamed(
                                          RouteHelper.editProfileScreen);
                                    },
                                    child: Container(
                                      height: 28,
                                      width: 28,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                      ),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(50),
                                        child: Image.asset(
                                          MyImages.profile,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      '${MyStrings.hello.tr} ${controller.name.tr}',
                                      style:
                                          semiBoldOverLargeManrope.copyWith(
                                        fontSize: Dimensions.fontLarge,
                                        fontWeight: FontWeight.w700,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                Get.toNamed(RouteHelper.notificationScreen);
                              },
                              icon: const Icon(
                                Icons.notifications_none,
                                size: 22,
                              ),
                              splashRadius: 18,
                            ),
                          ],
                        ),
                      ),

                      // 主体内容左右 16 边距
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // HanMou Go 欢迎卡片
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.03),
                                    blurRadius: 12,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '欢迎来到 HanMou Go',
                                    style: semiBoldOverLargeManrope.copyWith(
                                      fontSize: 20,
                                      color: MyColor.titleTextColor,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    '在你附近查找围棋点、约棋和学习围棋。',
                                    style: semiBoldOverLargeManrope.copyWith(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                      color: MyColor.titleTextColor
                                          .withOpacity(0.6),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 20),

                            // 三大功能入口：地图 / 约棋 / 课程
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildFeatureButton(
                                  icon: Icons.map,
                                  label: '地图查找\nGoPoint',
                                  onTap: () {
                                    Get.snackbar(
                                      '提示',
                                      '地图功能即将开放',
                                      snackPosition: SnackPosition.BOTTOM,
                                    );
                                  },
                                ),
                                _buildFeatureButton(
                                  icon: Icons.sports_kabaddi,
                                  label: '约棋\nMatch',
                                  onTap: () {
                                    Get.snackbar(
                                      '提示',
                                      '约棋系统开发中',
                                      snackPosition: SnackPosition.BOTTOM,
                                    );
                                  },
                                ),
                                _buildFeatureButton(
                                  icon: Icons.menu_book,
                                  label: '围棋\n课程',
                                  onTap: () {
                                    Get.snackbar(
                                      '提示',
                                      '课程系统开发中',
                                      snackPosition: SnackPosition.BOTTOM,
                                    );
                                  },
                                ),
                              ],
                            ),

                            const SizedBox(height: 24),

                            // 今日热门 GoPoint（原 Popular Hotels）
                            if (controller.popularHotelList.isNotEmpty) ...[
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '今日热门 GoPoint',
                                    style:
                                        semiBoldOverLargeManrope.copyWith(
                                      color: MyColor.titleTextColor,
                                    ),
                                  ),
                                  Text(
                                    '查看全部',
                                    style:
                                        semiBoldOverLargeManrope.copyWith(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                      color: MyColor.primaryColor,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              PopularHotelSection(controller: controller),
                              const SizedBox(height: 24),
                            ],

                            // 按城市浏览 GoPoint
                            if (controller.popularCityList.isNotEmpty) ...[
                              Text(
                                '按城市浏览 GoPoint',
                                style: semiBoldOverLargeManrope.copyWith(
                                  color: MyColor.titleTextColor,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const PopularCitySection(),
                              const SizedBox(height: 24),
                            ],

                            // 为你推荐的围棋点（原 Featured Hotels）
                            Text(
                              '为你推荐的围棋点',
                              style: semiBoldOverLargeManrope.copyWith(
                                color: MyColor.titleTextColor,
                              ),
                            ),
                            const SizedBox(height: 8),
                            FeaturedHotelSection(controller: controller),

                            SizedBox(height: size.height * 0.03),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// 首页三个圆角按钮
  Widget _buildFeatureButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 72,
            width: 72,
            decoration: BoxDecoration(
              color: MyColor.primaryColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(
              icon,
              size: 30,
              color: MyColor.primaryColor,
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 80,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: semiBoldOverLargeManrope.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: MyColor.titleTextColor,
            ),
          ),
        ),
      ],
    );
  }
}
