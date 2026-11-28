import 'package:diamond_club/feature/spa/spa_controller.dart';
import 'package:get/get.dart';

class SpaBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SpaController>(() => SpaController());
  }
}