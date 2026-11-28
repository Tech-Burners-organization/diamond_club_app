import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/feature/rooms/rooms_controllers.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class RoomPreviewScreen extends GetView<RoomPreviewController> {
  const RoomPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final room = c.room;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              // Header: category + counter, close button
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Obx(() {
                  final category = room.images[c.current.value].category;
                  return Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              category,
                              style: AppText.sans(
                                size: 18,
                                weight: FontWeight.w700,
                                color: DcColors.textDark,
                              ),
                            ),
                            Text(
                              c.counter,
                              style: AppText.sans(
                                size: 14,
                                color: Color(0xFF1C1C1E),
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: Get.back,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: DcColors.divider),
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 22,
                            color: DcColors.textDark,
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ),
              // Image pager + dots
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 260,
                        child: PageView.builder(
                          controller: c.pageController,
                          itemCount: room.images.length,
                          onPageChanged: c.onPageChanged,
                          itemBuilder: (context, i) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: SizedBox.expand(
                                  child: AppImage(room.images[i].image),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 14),
                      Obx(() {
                        final current = room.images[c.current.value].category;
                        return Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (final category in room.categories)
                              Container(
                                width: 6,
                                height: 6,
                                margin: const EdgeInsets.symmetric(horizontal: 3),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: category == current
                                      ? Colors.black
                                      : const Color(0xFFD0D0D0),
                                ),
                              ),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
              // Category thumbnail strip
              SizedBox(
                height: 88,
                child: Obx(() {
                  final current = room.images[c.current.value].category;
                  return ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: room.categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, i) {
                      final category = room.categories[i];
                      final selected = category == current;
                      final image = room.imagesOf(category).first.image;

                      return GestureDetector(
                        onTap: () => c.jumpToCategory(category),
                        child: Column(
                          children: [
                            Container(
                              width: 58,
                              height: 58,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: selected
                                      ? Colors.black
                                      : Colors.transparent,
                                  width: 2,
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: AppImage(image),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              category,
                              style: AppText.sans(
                                size: 13,
                                weight: FontWeight.w500,
                                color: DcColors.textDark,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}