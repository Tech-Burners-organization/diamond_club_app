import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/data/models/dining_models.dart';
import 'package:diamond_club/feature/dining/dining_controllers.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class RestaurantDetailsScreen extends GetView<RestaurantDetailsController> {
  const RestaurantDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final r = controller.restaurant;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              _mainImage(),
              _thumbnails(r.images),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  r.name,
                  textAlign: TextAlign.center,
                  style: AppText.sans(
                    size: 20,
                    weight: FontWeight.w700,
                    color: DcColors.textDark,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              Center(
                child: Text(
                  r.cuisine,
                  style: AppText.sans(size: 12, color: DcColors.textDark),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Divider(height: 1, color: DcColors.divider),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'About ${r.name}',
                      style: AppText.sans(
                        size: 14,
                        weight: FontWeight.w700,
                        color: DcColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      r.about,
                      style: AppText.sans(
                        size: 12,
                        color: DcColors.textDark,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Divider(height: 1, color: DcColors.divider),
                    const SizedBox(height: 16),
                    _sectionTitle(Icons.schedule, 'Schedule'),
                    const SizedBox(height: 10),
                    for (final row in r.schedule) _scheduleRow(row),
                    const SizedBox(height: 12),
                    _sectionTitle(Icons.checkroom_outlined, 'Dress Code'),
                    const SizedBox(height: 10),
                    Text(
                      r.dressCode,
                      style: AppText.sans(size: 12, color: DcColors.textDark),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _mainImage() {
    return SizedBox(
      height: 260,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Obx(
                  () => AppImage(
                controller.restaurant.images[controller.selectedIndex.value],
              ),
            ),
            // Close
            Positioned(
              top: 12,
              right: 12,
              child: GestureDetector(
                onTap: Get.back,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: const BoxDecoration(
                    color: Color(0xFF2B2B2B),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, color: Colors.white, size: 18),
                ),
              ),
            ),
            // Preview
            Positioned(
              right: 12,
              bottom: 12,
              child: GestureDetector(
                onTap: controller.onPreview,
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text('Preview', style: AppText.sans(size: 11)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _thumbnails(List<String> images) {
    return SizedBox(
      height: 64,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        itemCount: images.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          return GestureDetector(
            onTap: () => controller.selectImage(i),
            child: Obx(() {
              final selected = controller.selectedIndex.value == i;
              return Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: selected ? Colors.black : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: AppImage(images[i]),
                ),
              );
            }),
          );
        },
      ),
    );
  }

  Widget _sectionTitle(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, size: 18, color: DcColors.textDark),
        const SizedBox(width: 8),
        Text(
          title,
          style: AppText.sans(
            size: 13,
            weight: FontWeight.w600,
            color: DcColors.textDark,
          ),
        ),
      ],
    );
  }

  Widget _scheduleRow(ScheduleRow row) {
    final color = row.closed ? const Color(0xFFE53935) : DcColors.textDark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            row.days,
            style: AppText.sans(size: 12, color: DcColors.textDark),
          ),
          Text(
            row.hours,
            style: AppText.sans(size: 12, color: color),
          ),
        ],
      ),
    );
  }
}