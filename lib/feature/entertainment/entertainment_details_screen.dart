import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/data/models/experience_models.dart';
import 'package:diamond_club/feature/entertainment/entertainment_controllers.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class EntertainmentDetailsScreen
    extends GetView<EntertainmentDetailsController> {
  const EntertainmentDetailsScreen({super.key});

  static const double _cardHeight = 580;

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
                            'Entertainment',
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
                    GestureDetector(
                      onTap: Get.back,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 12,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.close,
                          size: 20,
                          color: DcColors.textDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Slider: baki jaygar vertical center e
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final cardHeight = (constraints.maxHeight - 40)
                        .clamp(300.0, _cardHeight)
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

  Widget _card(EntertainmentItem item, double cardHeight) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 25,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: Column(
          children: [
            SizedBox(
              height: cardHeight * 0.50,
              width: double.infinity,
              child: AppImage(item.image),
            ),
            const SizedBox(height: 10),
            _dots(),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                item.title,
                textAlign: TextAlign.center,
                style: AppText.sans(
                  size: 20,
                  weight: FontWeight.w500,
                  color: DcColors.textDark,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                child: Text(
                  item.detail,
                  textAlign: TextAlign.center,
                  style: AppText.sans(
                    size: 14,
                    color: DcColors.textDark,
                    height: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dots() {
    return Obx(
          () => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (int i = 0; i < controller.items.length; i++)
            Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: i == controller.current.value
                    ? Colors.black
                    : const Color(0xFFD0D0D0),
              ),
            ),
        ],
      ),
    );
  }
}