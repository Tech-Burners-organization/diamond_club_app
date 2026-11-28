import 'package:diamond_club/feature/attractions/attractions_controllers.dart';
import 'package:get/get.dart';

class AttractionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AttractionsController>(() => AttractionsController());
  }
}

class AttractionDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AttractionDetailsController>(
          () => AttractionDetailsController(),
    );
  }
}