import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/dining_models.dart';
import 'package:diamond_club/feature/pools/pools_controllers.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class PoolDetailsScreen extends GetView<PoolDetailsController> {
  const PoolDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pool = controller.pool;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              _mainImage(),
              _thumbnails(pool.images),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  pool.name,
                  textAlign: TextAlign.center,
                  style: AppText.sans(
                    size: 20,
                    weight: FontWeight.w700,
                    color: DcColors.textDark,
                  ),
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
                      'About ${pool.name}',
                      style: AppText.sans(
                        size: 14,
                        weight: FontWeight.w700,
                        color: DcColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      pool.about,
                      style: AppText.sans(
                        size: 12,
                        color: DcColors.textDark,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Divider(height: 1, color: DcColors.divider),
                    const SizedBox(height: 16),
                    _sectionTitle(
                      const Icon(
                        Icons.schedule,
                        size: 22,
                        color: DcColors.textDark,
                      ),
                      'Schedule',
                    ),
                    const SizedBox(height: 10),
                    for (final row in pool.schedule) _scheduleRow(row),
                    const SizedBox(height: 12),
                    _sectionTitle(
                      SvgPicture.asset(
                        ImagesLink.map,
                        width: 22,
                        height: 22,
                        color: Colors.black,
                      ),
                      'Location',
                    ),
                    const SizedBox(height: 10),
                    Text(
                      pool.locationDetail,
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
                controller.pool.images[controller.selectedIndex.value],
              ),
            ),
            Positioned(
              top: 12,
              right: 12,
              child: GestureDetector(
                onTap: Get.back,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.50),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, color: Colors.white, size: 22),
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
      height: 76,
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
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: selected ? Colors.black : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: AppImage(images[i]),
                ),
              );
            }),
          );
        },
      ),
    );
  }

  /// icon: Icon ba SvgPicture, jekono Widget
  Widget _sectionTitle(Widget icon, String title) {
    return Row(
      children: [
        icon,
        const SizedBox(width: 8),
        Text(
          title,
          style: AppText.sans(
            size: 16,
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
            style: AppText.sans(size: 13, color: DcColors.textDark),
          ),
          Text(row.hours, style: AppText.sans(size: 13, color: color)),
        ],
      ),
    );
  }
}