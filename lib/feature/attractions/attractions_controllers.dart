import 'package:diamond_club/data/models/people_places_models.dart';
import 'package:diamond_club/data/people_places_data.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

/// Screen 1: Attractions list
class AttractionsController extends GetxController {
  late final List<AttractionItem> items;

  @override
  void onInit() {
    super.onInit();
    // Event er nijer list thakle seta, na hole default
    final args = Get.arguments;
    items = args is List<AttractionItem> && args.isNotEmpty
        ? args
        : PeoplePlacesData.attractions;
  }

  void onItemTap(int index) {
    Get.toNamed(
      AppRoutes.ATTRACTIONDETAILS,
      arguments: {'items': items, 'index': index},
    );
  }
}

/// Screen 2: Attraction Details (swipe kora card)
class AttractionDetailsController extends GetxController {
  late final List<AttractionItem> items;
  late final PageController pageController;
  final RxInt current = 0.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>;
    items = args['items'] as List<AttractionItem>;
    current.value = args['index'] as int;
    pageController = PageController(
      initialPage: current.value,
      viewportFraction: 0.9,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void onPageChanged(int index) => current.value = index;

  String get counter {
    final total = items.length.toString().padLeft(2, '0');
    final index = (current.value + 1).toString().padLeft(2, '0');
    return '$index/$total';
  }

  Future<void> openMap(AttractionItem item) async {
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(item.mapQuery)}',
    );

    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened) {
        Get.snackbar('Map', 'Could not open the map.');
      }
    } catch (_) {
      Get.snackbar('Map', 'Could not open the map.');
    }
  }
}