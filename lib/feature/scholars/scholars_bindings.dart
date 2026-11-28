import 'package:diamond_club/feature/scholars/scholars_controllers.dart';
import 'package:get/get.dart';

class ScholarsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ScholarsController>(() => ScholarsController());
  }
}

class ScholarDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ScholarDetailsController>(() => ScholarDetailsController());
  }
}