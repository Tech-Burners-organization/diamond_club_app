import 'package:diamond_club/feature/wellness/wellness_controller.dart';
import 'package:get/get.dart';

class WellnessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WellnessController>(() => WellnessController());
  }
}