import 'package:diamond_club/data/models/room_models.dart';
import 'package:diamond_club/data/room_data.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Screen 1: Rooms & Suits list (resort onujayi alada rooms)
class RoomsController extends GetxController {
  late final List<RoomModel> rooms = Get.arguments is List<RoomModel>
      ? Get.arguments as List<RoomModel>
      : RoomData.defaultRooms;

  void onRoomTap(RoomModel room) {
    Get.toNamed(AppRoutes.ROOMDETAILS, arguments: room);
  }
}

/// Screen 2: Room Details
class RoomDetailsController extends GetxController {
  late final RoomModel room = Get.arguments as RoomModel;
  final RxInt selectedIndex = 0.obs;

  void selectImage(int index) => selectedIndex.value = index;

  void onSeeMore() => Get.toNamed(AppRoutes.ROOMGALLERY, arguments: room);
}

/// Screen 3: Room Gallery
class RoomGalleryController extends GetxController {
  late final RoomModel room = Get.arguments as RoomModel;

  void onImageTap(RoomImage image) {
    Get.toNamed(
      AppRoutes.ROOMPREVIEW,
      arguments: {'room': room, 'index': room.images.indexOf(image)},
    );
  }
}

/// Screen 4: Rooms Preview
class RoomPreviewController extends GetxController {
  late final RoomModel room;
  late final PageController pageController;
  final RxInt current = 0.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>;
    room = args['room'] as RoomModel;
    current.value = args['index'] as int;
    pageController = PageController(
      initialPage: current.value,
      viewportFraction: 0.92,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void onPageChanged(int index) => current.value = index;

  void jumpToCategory(String category) {
    pageController.jumpToPage(room.firstIndexOf(category));
  }

  String get counter {
    final total = room.images.length.toString().padLeft(2, '0');
    final index = (current.value + 1).toString().padLeft(2, '0');
    return '$index/$total';
  }
}