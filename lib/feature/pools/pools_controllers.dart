import 'package:diamond_club/data/amenity_data.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:get/get.dart';

/// Screen 1: Pools & Beach list (resort onujayi alada)
class PoolsController extends GetxController {
  late final List<PoolModel> pools = Get.arguments is List<PoolModel>
      ? Get.arguments as List<PoolModel>
      : AmenityData.pools;

  void onPoolTap(PoolModel pool) {
    Get.toNamed(AppRoutes.POOLDETAILS, arguments: pool);
  }
}

/// Screen 2: Pool Details
class PoolDetailsController extends GetxController {
  late final PoolModel pool = Get.arguments as PoolModel;
  final RxInt selectedIndex = 0.obs;

  void selectImage(int index) => selectedIndex.value = index;
}