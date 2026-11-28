import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/data/models/event_detail_models.dart';
import 'package:diamond_club/feature/event_details/event_details_controller.dart';
import 'package:diamond_club/feature/event_details/widgets/details_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class EventExperiencesScreen extends GetView<EventDetailsController> {
  const EventExperiencesScreen({super.key});

  /// Figma: full width card 257 x 116
  static const double _fullRatio = 257 / 116;

  /// Figma: half width card 122 x 80
  static const double _halfRatio = 122 / 80;

  @override
  Widget build(BuildContext context) {
    final e = controller.event;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              const DetailsTopBar(),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                  children: [
                    Text(
                      e.screenTitle,
                      style: AppText.sans(
                        size: 24,
                        weight: FontWeight.w700,
                        color: DcColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      e.screenSubtitle,
                      style: AppText.sans(size: 14, color: DcColors.textGrey),
                    ),
                    const SizedBox(height: 12),
                    const SectionTitle("Where you'll stay"),
                    for (final stay in e.stays)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: ImageTileCard(
                          image: stay.heroImage,
                          label: stay.name,
                          aspectRatio: e.stayAspectRatio,
                          onTap: () => controller.onResortTap(stay),
                        ),
                      ),
                    SectionTitle(e.experiencesTitle),
                    ..._experiences(e.experiences),
                    const SectionTitle('Explore'),
                    for (final tile in e.explore)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: ImageTileCard(
                          image: tile.image,
                          label: tile.label,
                          aspectRatio: _fullRatio,
                          onTap: () => controller.onTileTap(tile),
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

  /// Prothom 2 ta half-width (side by side), baki gulo full width
  List<Widget> _experiences(List<ImageTile> items) {
    final widgets = <Widget>[];
    final firstTwo = items.take(2).toList();

    if (firstTwo.isNotEmpty) {
      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            children: [
              for (int i = 0; i < firstTwo.length; i++) ...[
                if (i > 0) const SizedBox(width: 16),
                Expanded(
                  child: ImageTileCard(
                    image: firstTwo[i].image,
                    label: firstTwo[i].label,
                    aspectRatio: _halfRatio,
                    onTap: () => controller.onTileTap(firstTwo[i]),
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    }

    for (final tile in items.skip(2)) {
      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: ImageTileCard(
            image: tile.image,
            label: tile.label,
            aspectRatio: _fullRatio,
            onTap: () => controller.onTileTap(tile),
          ),
        ),
      );
    }

    return widgets;
  }
}