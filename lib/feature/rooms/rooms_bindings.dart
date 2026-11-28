import 'package:diamond_club/feature/rooms/rooms_controllers.dart';
import 'package:get/get.dart';

class RoomsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoomsController>(() => RoomsController());
  }
}

class RoomDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoomDetailsController>(() => RoomDetailsController());
  }
}

class RoomGalleryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoomGalleryController>(() => RoomGalleryController());
  }
}

class RoomPreviewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RoomPreviewController>(() => RoomPreviewController());
  }
}