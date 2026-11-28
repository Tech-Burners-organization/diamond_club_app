import 'package:diamond_club/feature/event_details/resort_details_controller.dart';
import 'package:get/get.dart';

class ResortDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ResortDetailsController>(() => ResortDetailsController());
  }
}