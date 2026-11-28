import 'package:diamond_club/data/casa_nizuc_web.dart';
import 'package:diamond_club/data/event_catalog.dart';
import 'package:diamond_club/data/models/content_models.dart';
import 'package:diamond_club/data/models/event_detail_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:diamond_club/widgets/info_modal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EventDetailsController extends GetxController {
  late final EventDetailModel event;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    event = EventCatalog.forProgram(args is ProgramModel ? args : null);
  }

  void onSeeDetails() => Get.toNamed(AppRoutes.EVENTEXPERIENCES);

  void onResortTap(ResortModel resort) {
    Get.toNamed(AppRoutes.RESORTDETAILS, arguments: resort);
  }

  void onTileTap(ImageTile tile) {
    switch (tile.label) {
      case 'Entertainment':
      // event.entertainment null hole default data dekhabe
        Get.toNamed(AppRoutes.ENTERTAINMENT, arguments: event.entertainment);
        break;
      case 'Kids Program':
        Get.toNamed(AppRoutes.KIDSPROGRAM, arguments: event.kidsPrograms);
        break;
      case 'Scholars':
      case 'Scholars & Cantor':
      // event.scholars null hole default scholars dekhabe
        Get.toNamed(AppRoutes.SCHOLARS, arguments: event.scholars);
        break;
      case 'Spa':
        Get.toNamed(AppRoutes.SPA);
        break;
      case 'Attractions':
        Get.toNamed(AppRoutes.ATTRACTIONS, arguments: event.attractions);
        break;
      case 'Kosher Supervision':
        InfoModal.show(CasaNizucWeb.kosherSupervision);
        break;
      case 'Our Chefs':
      case 'Chefs':
      case 'Celebrity Chefs':
        InfoModal.show(CasaNizucWeb.chefRogoff);
        break;
      case 'Beach Club':
        InfoModal.show(CasaNizucWeb.beachClub);
        break;
      case 'La Aldea':
        InfoModal.show(CasaNizucWeb.laAldea);
        break;
      default:
        _showComingSoon();
    }
  }

  void _showComingSoon() {
    Get.closeAllSnackbars();

    Get.snackbar(
      'Coming Soon',
      'This section will be available soon.',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      borderRadius: 12,
      backgroundColor: const Color(0xFF1A1A1A),
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }
}