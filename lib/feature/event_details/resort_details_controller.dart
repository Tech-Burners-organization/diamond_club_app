import 'package:diamond_club/data/gallery_data.dart';
import 'package:diamond_club/data/models/event_detail_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:get/get.dart';

class ResortDetailsController extends GetxController {
  late final ResortModel resort = Get.arguments as ResortModel;

  /// Resort-specific data null hole oi screen default placeholder dekhabe
  void onSectionTap(ImageTile tile) {
    switch (tile.label) {
      case 'Rooms & Suits':
        Get.toNamed(AppRoutes.ROOMSSUITS, arguments: resort.rooms);
        break;
      case 'Dining':
        Get.toNamed(AppRoutes.DINING, arguments: resort.dining);
        break;
      case 'Pools & Beach':
        Get.toNamed(AppRoutes.POOLS, arguments: resort.pools);
        break;
      case 'Wellness & Fitness':
        Get.toNamed(AppRoutes.WELLNESS, arguments: resort.wellness);
        break;
      case 'Spa':
        Get.toNamed(AppRoutes.SPA, arguments: resort.spa);
        break;
      case 'Gallery':
      case 'Resort Gallery':
        Get.toNamed(
          AppRoutes.RESORTGALLERY,
          arguments: GalleryData.fromResort(resort),
        );
        break;
    }
  }
}