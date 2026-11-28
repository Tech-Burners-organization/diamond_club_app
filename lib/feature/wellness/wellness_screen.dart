import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/feature/event_details/widgets/details_widgets.dart';
import 'package:diamond_club/feature/wellness/wellness_controller.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class WellnessScreen extends GetView<WellnessController> {
  const WellnessScreen({super.key});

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
              const DetailsTopBar(),
              Expanded(
                child: CustomScrollView(
                  controller: c.scrollController,
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                        child: Text(
                          'Wellness & Fitness',
                          style: AppText.sans(
                            size: 22,
                            weight: FontWeight.w700,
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
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 48),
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

class _TabsDelegate extends SliverPersistentHeaderDelegate {
  _TabsDelegate(this.controller);

  final WellnessController controller;

  @override
  double get minExtent => 46;

  @override
  double get maxExtent => 46;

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
                    height: 46,
                    margin: const EdgeInsets.only(right: 18),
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
                      controller.sections[i].title,
                      style: AppText.sans(
                        size: 14,
                        weight:
                        active == i ? FontWeight.w600 : FontWeight.w400,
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

  final WellnessController controller;
  final int index;

  @override
  Widget build(BuildContext context) {
    final section = controller.sections[index];

    return Column(
      key: controller.sectionKeys[index],
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 12),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              section.title,
              style: AppText.sans(
                size: 18,
                weight: FontWeight.w700,
                color: DcColors.textDark,
              ),
            ),
          ),
        ),
        for (int j = 0; j < section.items.length; j++)
          _WellnessRow(
            item: section.items[j],
            showDivider: j != section.items.length - 1,
            onTap: () => controller.onItemTap(section.items[j]),
          ),
      ],
    );
  }
}

class _WellnessRow extends StatelessWidget {
  const _WellnessRow({
    required this.item,
    required this.showDivider,
    required this.onTap,
  });

  final WellnessItem item;
  final bool showDivider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: SizedBox(
                    width: 100,
                    height: 100,
                    child: AppImage(item.image),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: AppText.sans(
                          size: 15,
                          weight: FontWeight.w700,
                          color: DcColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.sans(
                          size: 13,
                          color: DcColors.textGrey,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'See details',
                            style: AppText.sans(
                              size: 13,
                              weight: FontWeight.w600,
                              color: DcColors.textDark,
                            ),
                          ),
                          const SizedBox(width: 2),
                          const Icon(
                            Icons.chevron_right,
                            size: 18,
                            color: DcColors.textDark,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (showDivider) const Divider(height: 1, color: DcColors.divider),
        ],
      ),
    );
  }
}