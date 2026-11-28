import 'package:diamond_club/feature/dining/dining_controllers.dart';
import 'package:get/get.dart';

class DiningBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DiningController>(() => DiningController());
  }
}

class RestaurantDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RestaurantDetailsController>(
          () => RestaurantDetailsController(),
    );
  }
}

class RestaurantGalleryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RestaurantGalleryController>(
          () => RestaurantGalleryController(),
    );
  }
}