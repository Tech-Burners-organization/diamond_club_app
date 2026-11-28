import 'package:diamond_club/data/models/dining_models.dart';

class PoolModel {
  final String name;
  final String location; // list e dekhabe
  final String locationDetail; // details screen e dekhabe
  final String about;
  final List<String> images;
  final List<ScheduleRow> schedule;

  PoolModel({
    required this.name,
    required this.location,
    required this.locationDetail,
    required this.about,
    required this.images,
    required this.schedule,
  });

  String get thumbnail => images.first;
}

class WellnessItem {
  final String title;
  final String description;
  final String image;
  final PoolModel detail; // See details e ei data jabe

  WellnessItem({
    required this.title,
    required this.description,
    required this.image,
    required this.detail,
  });
}

class WellnessSection {
  final String title;
  final List<WellnessItem> items;

  WellnessSection({required this.title, required this.items});
}