import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/content_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:get/get.dart';

class EventsController extends GetxController {
  final List<ProgramModel> programs = [
    ProgramModel(
      title: 'Diamond Club Reserve',
      subtitle: 'Our most exclusive Passover experience',
      location: 'The Riviera Maya, Kanai',
      image: ImagesLink.programReserve,
    ),
    ProgramModel(
      title: 'Guettaway a DCV Program',
      subtitle: 'Elevated Pesach for the Heimish Family',
      location: 'The Riviera Maya, Amai',
      image: ImagesLink.programGuettaway,
    ),
    ProgramModel(
      title: 'Diamond Blue by DCV',
      subtitle: 'Luxury made accessible',
      location: 'Cancun Mexico',
      image: ImagesLink.programDiamondBlue,
    ),
  ];

  void onInquire() => Get.toNamed(AppRoutes.INQUIRYSCREEN);

  void onProgramTap(ProgramModel program) {
    Get.toNamed(AppRoutes.EVENTDETAILS, arguments: program);
  }
}