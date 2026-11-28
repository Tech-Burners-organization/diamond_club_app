import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/data/models/dining_models.dart';
import 'package:diamond_club/data/models/experience_models.dart';
import 'package:diamond_club/data/models/people_places_models.dart';
import 'package:diamond_club/data/models/room_models.dart';

class ImageTile {
  final String label;
  final String image;

  ImageTile({required this.label, required this.image});
}

class ResortModel {
  final String name;

  /// "Where you'll stay" card e dekhabe
  final String heroImage;

  /// Resort Details screen er hero te dekhabe. Na dile [heroImage] i use hoy.
  final String? detailHeroImage;

  final List<ImageTile> sections; // Rooms & Suits, Dining, Spa...

  /// Resort-specific data. Null hole oi screen default placeholder dekhabe.
  final List<RoomModel>? rooms;
  final List<RestaurantModel>? dining;
  final List<PoolModel>? pools;
  final List<WellnessSection>? wellness;
  final PoolModel? spa;

  ResortModel({
    required this.name,
    required this.heroImage,
    this.detailHeroImage,
    required this.sections,
    this.rooms,
    this.dining,
    this.pools,
    this.wellness,
    this.spa,
  });

  String get detailImage => detailHeroImage ?? heroImage;
}

class EventDetailModel {
  final String title;
  final String subtitle;
  final String heroImage;
  final List<String> partners;
  final List<String> highlights;
  final List<String> about;
  final List<ResortModel> stays;

  /// Experiences screen er heading. Null hole [title] / [subtitle] i dekhabe.
  /// (Gold: "Diamond Club Production", Blue: "Diamond Club Blue", Figma moto)
  final String? experiencesScreenTitle;
  final String? experiencesScreenSubtitle;

  /// "Where you'll stay" card er ratio (width / height).
  /// Reserve: 257/116, Gold ar Blue: 339/173 (Figma)
  final double stayAspectRatio;

  /// Experiences screen e section er nam (Gold, Blue te "Programs")
  final String experiencesTitle;
  final List<ImageTile> experiences;
  final List<ImageTile> explore;

  /// Ei event er scholars. Null hole default scholars dekhabe.
  final List<ScholarItem>? scholars;

  /// Ei event er Entertainment, Kids Program ar Attractions.
  /// Null hole default (ExperienceData / PeoplePlacesData) dekhabe.
  final List<EntertainmentItem>? entertainment;
  final List<KidsProgramItem>? kidsPrograms;
  final List<AttractionItem>? attractions;

  EventDetailModel({
    required this.title,
    required this.subtitle,
    required this.heroImage,
    required this.partners,
    required this.highlights,
    required this.about,
    required this.stays,
    this.experiencesScreenTitle,
    this.experiencesScreenSubtitle,
    this.stayAspectRatio = 257 / 116,
    this.experiencesTitle = 'Experiences',
    required this.experiences,
    required this.explore,
    this.scholars,
    this.entertainment,
    this.kidsPrograms,
    this.attractions,
  });

  String get screenTitle => experiencesScreenTitle ?? title;
  String get screenSubtitle => experiencesScreenSubtitle ?? subtitle;
}