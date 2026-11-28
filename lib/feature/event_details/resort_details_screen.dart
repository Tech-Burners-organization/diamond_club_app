import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/feature/event_details/resort_details_controller.dart';
import 'package:diamond_club/feature/event_details/widgets/details_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class ResortDetailsScreen extends GetView<ResortDetailsController> {
  const ResortDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resort = controller.resort;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: ListView(
          padding: EdgeInsets.zero,
          children: [
            DetailsHero(
              image: resort.detailImage,
              height: 240,
              alignment: Alignment.bottomCenter,
              // TODO: resort logo (St. Regis etc.) title er upore boshabo
              child: Text(
                resort.name,
                textAlign: TextAlign.center,
                style: AppText.sans(size: 24, weight: FontWeight.w500),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
              child: Column(
                children: [
                  for (final section in resort.sections)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: ImageTileCard(
                        image: section.image,
                        label: section.label,
                        height: 148,
                        onTap: () => controller.onSectionTap(section),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}