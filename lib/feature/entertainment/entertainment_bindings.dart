import 'package:diamond_club/feature/entertainment/entertainment_controllers.dart';
import 'package:get/get.dart';

class EntertainmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EntertainmentController>(() => EntertainmentController());
  }
}

class EntertainmentDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EntertainmentDetailsController>(
          () => EntertainmentDetailsController(),
    );
  }
}