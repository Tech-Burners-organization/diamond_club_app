import 'package:diamond_club/feature/kids_program/kids_controllers.dart';
import 'package:get/get.dart';

class KidsProgramBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KidsProgramController>(() => KidsProgramController());
  }
}

class KidsDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KidsDetailsController>(() => KidsDetailsController());
  }
}