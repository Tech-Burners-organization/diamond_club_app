import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/data/models/room_models.dart';
import 'package:diamond_club/feature/rooms/rooms_controllers.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class RoomGalleryScreen extends GetView<RoomGalleryController> {
  const RoomGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final room = controller.room;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 4, 20, 0),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: Get.back,
                      icon: const Icon(
                        Icons.arrow_back,
                        color: DcColors.textDark,
                      ),
                    ),
                    Text(
                      'Room Gallery',
                      style: AppText.sans(
                        size: 18,
                        weight: FontWeight.w500,
                        color: DcColors.textDark,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  children: [
                    for (final category in room.categories) ...[
                      Padding(
                        padding: const EdgeInsets.only(top: 12, bottom: 10),
                        child: Text(
                          category,
                          style: AppText.sans(
                            size: 16,
                            weight: FontWeight.w600,
                            color: DcColors.textDark,
                          ),
                        ),
                      ),
                      category == 'Overview'
                          ? _overview(room.imagesOf(category))
                          : _generic(room.imagesOf(category)),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tile(RoomImage image, {double? height, String? overlay}) {
    return GestureDetector(
      onTap: () => controller.onImageTap(image),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppImage(image.image),
              if (overlay != null)
                Container(
                  color: Colors.black.withValues(alpha: 0.5),
                  alignment: Alignment.center,
                  child: Text(
                    overlay,
                    style: AppText.sans(size: 22, weight: FontWeight.w700),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// 1 ta boro image, tarpor left tall + right e 2 ta (last e +N)
  Widget _overview(List<RoomImage> images) {
    if (images.length < 4) return _generic(images);

    final extra = images.length - 4;

    return Column(
      children: [
        _tile(images[0], height: 180),
        const SizedBox(height: 12),
        SizedBox(
          height: 240,
          child: Row(
            children: [
              Expanded(child: _tile(images[1])),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  children: [
                    Expanded(child: _tile(images[2])),
                    const SizedBox(height: 12),
                    Expanded(
                      child: _tile(
                        images[3],
                        overlay: extra > 0 ? '+$extra' : null,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 3+ image hole prothom 2 ta side by side, baki full width
  Widget _generic(List<RoomImage> images) {
    final widgets = <Widget>[];
    var rest = images;

    if (images.length >= 3) {
      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: SizedBox(
            height: 140,
            child: Row(
              children: [
                Expanded(child: _tile(images[0])),
                const SizedBox(width: 12),
                Expanded(child: _tile(images[1])),
              ],
            ),
          ),
        ),
      );
      rest = images.skip(2).toList();
    }

    for (final image in rest) {
      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _tile(image, height: 170),
        ),
      );
    }

    return Column(children: widgets);
  }
}