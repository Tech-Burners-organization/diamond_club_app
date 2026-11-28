import 'package:diamond_club/data/dining_data.dart';
import 'package:diamond_club/data/models/dining_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Screen 1: Dining list (resort onujayi alada)
class DiningController extends GetxController {
  late final List<RestaurantModel> restaurants =
  Get.arguments is List<RestaurantModel>
      ? Get.arguments as List<RestaurantModel>
      : DiningData.restaurants;

  void onRestaurantTap(RestaurantModel restaurant) {
    Get.toNamed(AppRoutes.RESTAURANTDETAILS, arguments: restaurant);
  }
}

/// Screen 2: Restaurant Details
class RestaurantDetailsController extends GetxController {
  late final RestaurantModel restaurant = Get.arguments as RestaurantModel;
  final RxInt selectedIndex = 0.obs;

  void selectImage(int index) => selectedIndex.value = index;

  /// Preview: je image select kora ache oi theke gallery shuru
  void onPreview() {
    Get.toNamed(
      AppRoutes.RESTAURANTGALLERY,
      arguments: {
        'restaurant': restaurant,
        'index': selectedIndex.value,
      },
    );
  }
}

/// Screen 3: Restaurant Gallery (swipe kora preview)
class RestaurantGalleryController extends GetxController {
  late final RestaurantModel restaurant;
  late final PageController pageController;
  final RxInt current = 0.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>;
    restaurant = args['restaurant'] as RestaurantModel;
    current.value = args['index'] as int;
    pageController = PageController(
      initialPage: current.value,
      viewportFraction: 0.92,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void onPageChanged(int index) => current.value = index;

  String get counter {
    final total = restaurant.images.length.toString().padLeft(2, '0');
    final index = (current.value + 1).toString().padLeft(2, '0');
    return '$index/$total';
  }
}