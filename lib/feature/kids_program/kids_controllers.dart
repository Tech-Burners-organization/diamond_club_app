import 'package:diamond_club/data/experience_data.dart';
import 'package:diamond_club/data/models/experience_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:get/get.dart';

/// Screen 1: Kids Program list
class KidsProgramController extends GetxController {
  late final List<KidsProgramItem> items;

  @override
  void onInit() {
    super.onInit();
    // Event er nijer list thakle seta, na hole default
    final args = Get.arguments;
    items = args is List<KidsProgramItem> && args.isNotEmpty
        ? args
        : ExperienceData.kidsPrograms;
  }

  void onItemTap(KidsProgramItem item) {
    Get.toNamed(AppRoutes.KIDSDETAILS, arguments: item);
  }
}

/// Screen 2: Day Camp / Babysitting details
class KidsDetailsController extends GetxController {
  late final KidsProgramItem item = Get.arguments as KidsProgramItem;
  final RxInt selectedIndex = 0.obs;

  void selectImage(int index) => selectedIndex.value = index;
}