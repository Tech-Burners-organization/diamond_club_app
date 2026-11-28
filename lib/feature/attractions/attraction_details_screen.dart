import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/data/models/people_places_models.dart';
import 'package:diamond_club/feature/attractions/attractions_controllers.dart';
import 'package:diamond_club/widgets/app_close_button.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:diamond_club/widgets/pager_dots.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AttractionDetailsScreen extends GetView<AttractionDetailsController> {
  const AttractionDetailsScreen({super.key});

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
              // Header: title + counter, close button
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Attractions',
                            style: AppText.sans(
                              size: 18,
                              weight: FontWeight.w500,
                              color: DcColors.textDark,
                            ),
                          ),
                          Obx(
                                () => Text(
                              c.counter,
                              style: AppText.sans(
                                size: 14,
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
              // Slider: baki jaygar vertical center e
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final cardHeight = (constraints.maxHeight - 40)
                        .clamp(360.0, 520.0)
                        .toDouble();

                    return Center(
                      child: SizedBox(
                        height: cardHeight,
                        child: PageView.builder(
                          controller: c.pageController,
                          clipBehavior: Clip.none,
                          itemCount: c.items.length,
                          onPageChanged: c.onPageChanged,
                          itemBuilder: (context, i) {
                            return Padding(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 6),
                              child: _card(c.items[i], cardHeight),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card(AttractionItem item, double cardHeight) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: 0.3),
            blurRadius: 12,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Container(
          color: Colors.white,
          child: Column(
            children: [
              SizedBox(
                height: cardHeight * 0.5,
                width: double.infinity,
                child: AppImage(item.image),
              ),
              const SizedBox(height: 10),
              Obx(
                    () => PagerDots(
                  count: controller.items.length,
                  current: controller.current.value,
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  item.title,
                  textAlign: TextAlign.center,
                  style: AppText.sans(
                    size: 14,
                    weight: FontWeight.w600,
                    color: DcColors.textDark,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    item.detail,
                    textAlign: TextAlign.center,
                    style: AppText.sans(
                      size: 12,
                      color: DcColors.textDark,
                      height: 1.5,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 18),
                child: OutlinedButton.icon(
                  onPressed: () => controller.openMap(item),
                  icon: const Icon(
                    Icons.map_outlined,
                    size: 18,
                    color: DcColors.textDark,
                  ),
                  label: Text(
                    'See on map',
                    style: AppText.sans(
                      size: 13,
                      weight: FontWeight.w500,
                      color: DcColors.textDark,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: DcColors.textDark),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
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