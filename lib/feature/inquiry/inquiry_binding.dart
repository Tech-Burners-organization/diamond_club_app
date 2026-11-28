import 'package:diamond_club/feature/inquiry/inquiry_controller.dart';
import 'package:get/get.dart';

class InquiryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InquiryController>(() => InquiryController());
  }
}