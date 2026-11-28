import 'package:diamond_club/feature/events/events_controller.dart';
import 'package:diamond_club/feature/explore/explore_controller.dart';
import 'package:diamond_club/feature/navigation/navigation_controller.dart';
import 'package:diamond_club/feature/profile/profile_controller.dart';
import 'package:get/get.dart';

class NavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NavigationController>(() => NavigationController());
    Get.lazyPut<ExploreController>(() => ExploreController());
    Get.lazyPut<EventsController>(() => EventsController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}