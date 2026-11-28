import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/data/models/dining_models.dart';
import 'package:diamond_club/feature/dining/dining_controllers.dart';
import 'package:diamond_club/feature/event_details/widgets/details_widgets.dart';
import 'package:diamond_club/widgets/asset_backdrop.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class DiningScreen extends GetView<DiningController> {
  const DiningScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                      'Dining',
                      style: AppText.sans(
                        size: 22,
                        weight: FontWeight.w700,
                        color: DcColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 16),
                    for (final restaurant in controller.restaurants)
                      _RestaurantCard(
                        restaurant: restaurant,
                        onTap: () => controller.onRestaurantTap(restaurant),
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

class _RestaurantCard extends StatelessWidget {
  const _RestaurantCard({required this.restaurant, required this.onTap});

  final RestaurantModel restaurant;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final showCuisine =
        restaurant.showCuisineInList && restaurant.cuisine.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            height: 145,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                AssetBackdrop(
                  image: restaurant.thumbnail,
                  topOpacity: 0.05,
                  bottomOpacity: 0.75,
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          restaurant.name,
                          style: AppText.sans(
                            size: 16,
                            weight: FontWeight.w700,
                          ),
                        ),
                        if (showCuisine) ...[
                          const SizedBox(height: 2),
                          Text(
                            restaurant.cuisine,
                            style: AppText.sans(size: 12),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}