import 'package:diamond_club/feature/gallery/gallery_controllers.dart';
import 'package:get/get.dart';

class ResortGalleryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ResortGalleryController>(() => ResortGalleryController());
  }
}

class GalleryPreviewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GalleryPreviewController>(() => GalleryPreviewController());
  }
}