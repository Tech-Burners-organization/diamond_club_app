import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/feature/gallery/gallery_controllers.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class ResortGalleryScreen extends GetView<ResortGalleryController> {
  const ResortGalleryScreen({super.key});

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
              _TopBar(controller: c),
              Expanded(
                child: CustomScrollView(
                  controller: c.scrollController,
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                        child: Text(
                          'Resort Gallery',
                          style: AppText.sans(
                            size: 24,
                            weight: FontWeight.w500,
                            color: DcColors.textDark,
                          ),
                        ),
                      ),
                    ),
                    SliverPersistentHeader(
                      pinned: true,
                      delegate: _TabsDelegate(c),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                        child: Column(
                          children: [
                            for (int i = 0; i < c.sections.length; i++)
                              _SectionView(controller: c, index: i),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.controller});

  final ResortGalleryController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 20, 0),
      child: Obx(() {
        final collapsed = controller.titleCollapsed.value;

        return Row(
          children: [
            GestureDetector(
              onTap: Get.back,
              child: collapsed
                  ? const Padding(
                padding: EdgeInsets.all(4),
                child: Icon(Icons.arrow_back, color: DcColors.textDark),
              )
                  : Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: DcColors.divider),
                ),
                child: const Icon(
                  Icons.chevron_left,
                  color: DcColors.textDark,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AnimatedOpacity(
                opacity: collapsed ? 1 : 0,
                duration: const Duration(milliseconds: 150),
                child: Text(
                  'Resort Gallery',
                  style: AppText.sans(
                    size: 14,
                    weight: FontWeight.w500,
                    color: DcColors.textDark,
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () => Get.toNamed(AppRoutes.INQUIRYSCREEN),
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: const Color(0xFF6B6B6B),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Inquire',
                  style: AppText.sans(size: 12, weight: FontWeight.w500),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _TabsDelegate extends SliverPersistentHeaderDelegate {
  _TabsDelegate(this.controller);

  final ResortGalleryController controller;

  @override
  double get minExtent => 44;

  @override
  double get maxExtent => 44;

  @override
  Widget build(
      BuildContext context,
      double shrinkOffset,
      bool overlapsContent,
      ) {
    return Container(
      key: controller.tabsKey,
      color: Colors.white,
      child: Obx(() {
        final active = controller.activeTab.value;

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              for (int i = 0; i < controller.sections.length; i++)
                GestureDetector(
                  onTap: () => controller.onTabTap(i),
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    height: 44,
                    margin: const EdgeInsets.only(right: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: active == i
                              ? DcColors.textDark
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                    ),
                    child: Text(
                      controller.sections[i].tab,
                      style: AppText.sans(
                        size: 16,
                        weight:
                        active == i ? FontWeight.w500 : FontWeight.w400,
                        color: active == i
                            ? DcColors.textDark
                            : DcColors.textGrey,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }

  @override
  bool shouldRebuild(covariant _TabsDelegate oldDelegate) => false;
}

class _SectionView extends StatelessWidget {
  const _SectionView({required this.controller, required this.index});

  final ResortGalleryController controller;
  final int index;

  @override
  Widget build(BuildContext context) {
    final section = controller.sections[index];
    final images = section.images;

    return Column(
      key: controller.sectionKeys[index],
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 10),
          child: Text(
            section.title,
            style: AppText.sans(
              size: 16,
              weight: FontWeight.w500,
              color: DcColors.textDark,
            ),
          ),
        ),
        index == 0 && images.length >= 4
            ? _mosaic(images)
            : _standard(images),
      ],
    );
  }

  Widget _tile(int imageIndex, {double? height, String? overlay}) {
    final image = controller.sections[index].images[imageIndex];

    return GestureDetector(
      onTap: () => controller.onPhotoTap(index, imageIndex),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppImage(image),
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

  /// 1 ta wide, tarpor left tall + right e 2 ta (last e +N)
  Widget _mosaic(List<String> images) {
    final extra = images.length - 4;

    return Column(
      children: [
        _tile(0, height: 180),
        const SizedBox(height: 12),
        SizedBox(
          height: 260,
          child: Row(
            children: [
              Expanded(child: _tile(1)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  children: [
                    Expanded(child: _tile(2)),
                    const SizedBox(height: 12),
                    Expanded(
                      child: _tile(3, overlay: extra > 0 ? '+$extra' : null),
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

  /// Image sonkkha bijor hole (3, 5..) prothom 2 ta side by side, baki full width
  Widget _standard(List<String> images) {
    final widgets = <Widget>[];
    var start = 0;

    if (images.length >= 3 && images.length.isOdd) {
      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: SizedBox(
            height: 148,
            child: Row(
              children: [
                Expanded(child: _tile(0)),
                const SizedBox(width: 12),
                Expanded(child: _tile(1)),
              ],
            ),
          ),
        ),
      );
      start = 2;
    }

    for (int i = start; i < images.length; i++) {
      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _tile(i, height: 180),
        ),
      );
    }

    return Column(children: widgets);
  }
}