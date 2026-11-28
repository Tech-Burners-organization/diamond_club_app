import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/feature/event_details/event_details_controller.dart';
import 'package:diamond_club/feature/event_details/widgets/details_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class EventDetailsScreen extends GetView<EventDetailsController> {
  const EventDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final e = controller.event;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  DetailsHero(
                    image: e.heroImage,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          e.title.toUpperCase(),
                          style: AppText.serif(
                            size: 22,
                            weight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(e.subtitle, style: AppText.sans(size: 12)),
                      ],
                    ),
                  ),
                  _partners(e.partners),
                  _highlights(e.highlights),
                  _about(e.about),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: DcColors.divider)),
              ),
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 08),
              child: SafeArea(
                top: false,
                minimum: const EdgeInsets.only(bottom: 12),
                child: SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: controller.onSeeDetails,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: DcColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: const StadiumBorder(),
                    ),
                    child: Text(
                      'See Details',
                      style: AppText.sans(size: 14, weight: FontWeight.w700),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TODO: text-er bodole partner logo image boshabo
  Widget _partners(List<String> partners) {
    final items = <Widget>[];
    for (int i = 0; i < partners.length; i++) {
      if (i > 0) {
        items.add(Container(width: 1, height: 48, color: DcColors.divider));
      }
      items.add(
        Expanded(
          child: Center(
            child: Text(
              partners[i],
              textAlign: TextAlign.center,
              style: AppText.serif(
                size: 14,
                weight: FontWeight.w700,
                color: DcColors.textDark,
                letterSpacing: 1,
              ),
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Row(children: items),
    );
  }

  Widget _highlights(List<String> highlights) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: highlights
            .map(
              (text) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                const Icon(
                  Icons.keyboard_double_arrow_right,
                  color: DcColors.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    text,
                    style: AppText.sans(size: 14, color: DcColors.textDark),
                  ),
                ),
              ],
            ),
          ),
        )
            .toList(),
      ),
    );
  }

  Widget _about(List<String> paragraphs) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About This Event',
            style: AppText.sans(
              size: 16,
              weight: FontWeight.w600,
              color: DcColors.textDark,
            ),
          ),
          const SizedBox(height: 6),
          for (final p in paragraphs)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                p,
                style: AppText.sans(
                  size: 14,
                  color: DcColors.textDark,
                  height: 1.5,
                ),
              ),
            ),
        ],
      ),
    );
  }
}