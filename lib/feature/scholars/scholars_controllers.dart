import 'package:diamond_club/data/models/people_places_models.dart';
import 'package:diamond_club/data/people_places_data.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Screen 1: Scholars list (event onujayi alada)
class ScholarsController extends GetxController {
  late final List<ScholarItem> items = Get.arguments is List<ScholarItem>
      ? Get.arguments as List<ScholarItem>
      : PeoplePlacesData.scholars;

  void onItemTap(int index) {
    final item = items[index];

    if (item.comingSoon) {
      _showComingSoon();
      return;
    }

    // Details slider e shudhu real scholar gulo
    final real = items.where((i) => !i.comingSoon).toList();

    Get.toNamed(
      AppRoutes.SCHOLARDETAILS,
      arguments: {'items': real, 'index': real.indexOf(item)},
    );
  }

  void _showComingSoon() {
    Get.closeAllSnackbars();

    Get.snackbar(
      'Coming Soon',
      'Speaker details will be available soon.',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      borderRadius: 12,
      backgroundColor: const Color(0xFF1A1A1A),
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }
}

/// Screen 2: Scholars Details (swipe kora card)
class ScholarDetailsController extends GetxController {
  late final List<ScholarItem> items;
  late final PageController pageController;
  final RxInt current = 0.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>;
    items = args['items'] as List<ScholarItem>;
    current.value = args['index'] as int;
    pageController = PageController(
      initialPage: current.value,
      viewportFraction: 0.88,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void onPageChanged(int index) => current.value = index;
}