import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/feature/gallery/gallery_controllers.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class GalleryPreviewScreen extends GetView<GalleryPreviewController> {
  const GalleryPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = controller;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              // Header: section name + counter, close button
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Obx(() {
                  final title = c.sections[c.currentSection].title;
                  return Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: AppText.sans(
                                size: 18,
                                weight: FontWeight.w500,
                                color: DcColors.textDark,
                              ),
                            ),
                            Text(
                              c.counter,
                              style: AppText.sans(
                                size: 14,
                                color: Color(0xFF6B7280),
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
              // Pager + dots
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 260,
                        child: PageView.builder(
                          controller: c.pageController,
                          itemCount: c.photos.length,
                          onPageChanged: c.onPageChanged,
                          itemBuilder: (context, i) {
                            return Padding(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 4),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(24),
                                child: SizedBox.expand(
                                  child: AppImage(c.photos[i].image),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 14),
                      Obx(() {
                        final current = c.currentSection;
                        return Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (int i = 0; i < c.sections.length; i++)
                              Container(
                                width: 6,
                                height: 6,
                                margin:
                                const EdgeInsets.symmetric(horizontal: 3),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: i == current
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
              // Section thumbnail strip
              SizedBox(
                height: 95,
                child: Obx(() {
                  final current = c.currentSection;
                  return ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: c.sections.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 14),
                    itemBuilder: (context, i) {
                      final section = c.sections[i];
                      final selected = i == current;

                      return GestureDetector(
                        onTap: () => c.jumpToSection(i),
                        child: SizedBox(
                          width: 60,
                          child: Column(
                            children: [
                              Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: selected
                                        ? Colors.black
                                        : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(14),
                                  child: AppImage(section.images.first),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                section.title,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppText.sans(
                                  size: 12,
                                  color: DcColors.textDark,
                                  height: 1.2,
                                ),
                              ),
                            ],
                          ),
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