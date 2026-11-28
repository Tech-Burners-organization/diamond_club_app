import 'package:diamond_club/data/experience_data.dart';
import 'package:diamond_club/data/models/experience_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Screen 1: Entertainment list
class EntertainmentController extends GetxController {
  late final List<EntertainmentItem> items;

  @override
  void onInit() {
    super.onInit();
    // Event er nijer list thakle seta, na hole default
    final args = Get.arguments;
    items = args is List<EntertainmentItem> && args.isNotEmpty
        ? args
        : ExperienceData.entertainment;
  }

  void onItemTap(int index) {
    Get.toNamed(
      AppRoutes.ENTERTAINMENTDETAILS,
      arguments: {'items': items, 'index': index},
    );
  }
}

/// Screen 2: Entertainment Details (swipe kora card)
class EntertainmentDetailsController extends GetxController {
  late final List<EntertainmentItem> items;
  late final PageController pageController;
  final RxInt current = 0.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>;
    items = args['items'] as List<EntertainmentItem>;
    current.value = args['index'] as int;
    pageController = PageController(
      initialPage: current.value,
      viewportFraction: 0.86,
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
}