import 'package:diamond_club/feature/pools/pools_controllers.dart';
import 'package:get/get.dart';

class PoolsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PoolsController>(() => PoolsController());
  }
}

class PoolDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PoolDetailsController>(() => PoolDetailsController());
  }
}