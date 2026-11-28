import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/feature/dining/dining_controllers.dart';
import 'package:diamond_club/widgets/app_close_button.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:diamond_club/widgets/pager_dots.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class RestaurantGalleryScreen extends GetView<RestaurantGalleryController> {
  const RestaurantGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final images = c.restaurant.images;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              // Header: restaurant nam + counter, close button
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            c.restaurant.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.sans(
                              size: 15,
                              weight: FontWeight.w700,
                              color: DcColors.textDark,
                            ),
                          ),
                          Obx(
                                () => Text(
                              c.counter,
                              style: AppText.sans(
                                size: 11,
                                color: DcColors.textGrey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const AppCloseButton(),
                  ],
                ),
              ),
              // Pager + dots: baki jaygar majhkhane
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 260,
                        child: PageView.builder(
                          controller: c.pageController,
                          itemCount: images.length,
                          onPageChanged: c.onPageChanged,
                          itemBuilder: (context, i) {
                            return Padding(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 4),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(24),
                                child: SizedBox.expand(
                                  child: AppImage(images[i]),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 14),
                      Obx(
                            () => PagerDots(
                          count: images.length,
                          current: c.current.value,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}