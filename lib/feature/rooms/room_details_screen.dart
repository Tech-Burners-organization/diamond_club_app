import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/feature/rooms/rooms_controllers.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class RoomDetailsScreen extends GetView<RoomDetailsController> {
  const RoomDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final room = controller.room;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              _mainImage(),
              _thumbnails(),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  room.name,
                  textAlign: TextAlign.center,
                  style: AppText.sans(
                    size: 20,
                    weight: FontWeight.w700,
                    color: DcColors.textDark,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              _specsRow(),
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
                      'About ${room.name}',
                      style: AppText.sans(
                        size: 14,
                        weight: FontWeight.w700,
                        color: DcColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      room.about,
                      style: AppText.sans(
                        size: 12,
                        color: DcColors.textDark,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Divider(height: 1, color: DcColors.divider),
                    const SizedBox(height: 16),
                    _FeatureSection(
                      icon: Icons.bed_outlined,
                      title: 'Beds and Bedding',
                      items: room.bedsAndBedding,
                      note: room.beddingNote,
                    ),
                    _FeatureSection(
                      icon: Icons.door_front_door_outlined,
                      title: 'Room Features',
                      items: room.roomFeatures,
                    ),
                    _FeatureSection(
                      icon: Icons.bathtub_outlined,
                      title: 'Bath and Bathroom Features',
                      items: room.bathFeatures,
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

  /// Upor-baam ar upor-dan kone radius (Figma: 24), niche sharp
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
                controller.room.images[controller.selectedIndex.value].image,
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
                  decoration: const BoxDecoration(
                    color: Color(0xFF2B2B2B),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, color: Colors.white, size: 22),
                ),
              ),
            ),
            Positioned(
              right: 12,
              bottom: 12,
              child: GestureDetector(
                onTap: controller.onSeeMore,
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text('See more', style: AppText.sans(size: 11)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _thumbnails() {
    final images = controller.room.images;
    final count = images.length > 10 ? 10 : images.length;

    return SizedBox(
      height: 60,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: count,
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
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: selected ? Colors.black : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: AppImage(images[i].image),
                ),
              );
            }),
          );
        },
      ),
    );
  }

  /// view khali hole oita ar tar separator dekhabe na
  Widget _specsRow() {
    final room = controller.room;
    final style = AppText.sans(size: 12, color: DcColors.textDark);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(room.sqFt, style: style),
        const SizedBox(width: 8),
        Text('•', style: style),
        const SizedBox(width: 8),
        Text(room.sqM, style: style),
        if (room.view.isNotEmpty) ...[
          const SizedBox(width: 10),
          Container(width: 1, height: 12, color: DcColors.divider),
          const SizedBox(width: 10),
          Flexible(child: Text(room.view, style: style)),
        ],
      ],
    );
  }
}

class _FeatureSection extends StatelessWidget {
  const _FeatureSection({
    required this.icon,
    required this.title,
    required this.items,
    this.note,
  });

  final IconData icon;
  final String title;
  final List<String> items;
  final String? note;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
          ),
          const SizedBox(height: 10),
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  const Icon(Icons.done_all, size: 14, color: DcColors.textGrey),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      item,
                      style: AppText.sans(size: 12, color: DcColors.textDark),
                    ),
                  ),
                ],
              ),
            ),
          if (note != null)
            Text(
              note!,
              style: AppText.sans(size: 11, color: DcColors.textGrey),
            ),
        ],
      ),
    );
  }
}