import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/feature/scholars/scholars_controllers.dart';
import 'package:diamond_club/feature/scholars/widgets/scholar_card.dart';
import 'package:diamond_club/widgets/app_close_button.dart';
import 'package:diamond_club/widgets/pager_dots.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class ScholarDetailsScreen extends GetView<ScholarDetailsController> {
  const ScholarDetailsScreen({super.key});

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
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Scholars Details',
                        style: AppText.sans(
                          size: 24,
                          weight: FontWeight.w500,
                          color: DcColors.textDark,
                        ),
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
                    // 1) avatar boro hoise tai height ektu barano
                    final cardHeight = (constraints.maxHeight - 60)
                        .clamp(340.0, 480.0)
                        .toDouble();

                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            height: cardHeight,
                            child: PageView.builder(
                              controller: c.pageController,
                              clipBehavior: Clip.none,
                              itemCount: c.items.length,
                              onPageChanged: c.onPageChanged,
                              itemBuilder: (context, i) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                  ),
                                  child: ScholarCard(
                                    item: c.items[i],
                                    expanded: true,
                                    // 2) details e image 160
                                    avatarSize: 160,
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 16),
                          Obx(
                                () => PagerDots(
                              count: c.items.length,
                              current: c.current.value,
                            ),
                          ),
                        ],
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
}