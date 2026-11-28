import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/data/models/experience_models.dart';
import 'package:diamond_club/feature/kids_program/kids_controllers.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class KidsDetailsScreen extends GetView<KidsDetailsController> {
  const KidsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final item = controller.item;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              _mainImage(),
              if (item.images.length > 1) _thumbnails(item.images),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  item.detailTitle,
                  textAlign: TextAlign.center,
                  style: AppText.sans(
                    size: 24,
                    weight: FontWeight.w500,
                    color: DcColors.textDark,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  item.detailSummary,
                  textAlign: TextAlign.center,
                  style: AppText.sans(
                    size: 14,
                    color: DcColors.textDark,
                    height: 1.5,
                  ),
                ),
              ),
              if (item.body.isNotEmpty) _body(item),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _mainImage() {
    return SizedBox(
      height: 240,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Obx(
                  () => AppImage(
                controller.item.images[controller.selectedIndex.value],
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
      height: 88,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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

  Widget _body(KidsProgramItem item) {
    final bodyStyle = AppText.sans(
      size: 14,
      color: DcColors.textDark,
      height: 1.5,
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(height: 1, color: DcColors.divider),
          const SizedBox(height: 16),
          if (item.bodyTitle != null) ...[
            Text(
              item.bodyTitle!,
              style: AppText.sans(
                size: 16,
                weight: FontWeight.w500,
                color: DcColors.textDark,
              ),
            ),
            const SizedBox(height: 10),
          ],
          for (final block in item.body)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (block.heading != null)
                    Text(
                      block.heading!,
                      style: bodyStyle.copyWith(fontWeight: FontWeight.w600),
                    ),
                  Text(block.text, style: bodyStyle),
                ],
              ),
            ),
        ],
      ),
    );
  }
}