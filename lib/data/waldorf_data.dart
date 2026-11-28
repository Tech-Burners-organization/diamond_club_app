import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/data/models/dining_models.dart';
import 'package:diamond_club/data/models/people_places_models.dart';
import 'package:diamond_club/data/models/room_models.dart';
import 'package:diamond_club/data/people_places_data.dart';
import 'package:diamond_club/data/resort_amenities.dart';

/// Waldorf Astoria Riviera Maya er data (Diamond Club Gold).
/// TODO: API ready hole ei file API response diye replace hobe.
class WaldorfData {
  WaldorfData._();

  // ======================================================================
  // ROOMS & SUITS
  // ======================================================================
  static const String _about =
      '1 King or 2 Queen Beds – Rollaway Bed Available upon request, Private Balcony with Soaking Tub, Connecting Rooms Available';

  static const List<String> _bedding = [
    '1 King or 2 Queen Beds',
    'Cribs permitted',
    'Duvet and Frette luxury linens',
  ];

  static const List<String> _roomFeatures = [
    'Air-conditioned',
    'Connecting rooms are available (for some rooms)',
    'Terrace',
  ];

  static const List<String> _bathFeatures = [
    'Marble bathroom',
    'Separate bathtub and shower',
    'Double vanities',
    'Whirlpool fits 1',
  ];

  static const List<String> _roomPhotos = [
    ImagesLink.waldorf_ocean_front_view,
    ImagesLink.waldorf_deluxe_ocean_front_view_room,
    ImagesLink.waldorf_swim_up_pool_room,
    ImagesLink.waldorf_room_suits,
    ImagesLink.waldorf_specialty_suites,
  ];

  /// Room gallery: Overview, Bedroom, Terrace, Bathroom (Figma moto).
  /// TODO: Waldorf er nijer terrace/bathroom photo ekhono pai ni. Figma te oi photo gulo
  /// Casa Nizuc er moto, tai nizuc_* reuse kora. Waldorf photo pele ekhane replace hobe.
  static List<RoomImage> _images(String own) {
    final others = _roomPhotos.where((p) => p != own).toList();

    return [
      // Overview: wide, tall-left, top-right, overlay(+N) er serial
      RoomImage(category: 'Overview', image: own),
      RoomImage(category: 'Overview', image: others.first),
      RoomImage(category: 'Overview', image: ImagesLink.nizuc_bathroom_1),
      RoomImage(category: 'Overview', image: ImagesLink.nizuc_tarrace),
      for (final p in others.skip(1))
        RoomImage(category: 'Overview', image: p),
      RoomImage(category: 'Overview', image: ImagesLink.nizuc_bathroom_2),
      // Bedroom: 2 ta side by side + 1 ta wide
      RoomImage(category: 'Bedroom', image: own),
      RoomImage(category: 'Bedroom', image: others.first),
      RoomImage(category: 'Bedroom', image: ImagesLink.nizuc_tarrace),
      // Terrace
      RoomImage(category: 'Terrace', image: ImagesLink.nizuc_tarrace),
      // Bathroom
      RoomImage(category: 'Bathroom', image: ImagesLink.nizuc_bathroom_1),
      RoomImage(category: 'Bathroom', image: ImagesLink.nizuc_bathroom_2),
    ];
  }

  static RoomModel _room(
      String name,
      String beds,
      String photo, {
        String sqFt = '675 Sq Ft.',
        String sqM = '62.7 Sq M.',
      }) {
    return RoomModel(
      name: name,
      beds: beds,
      view: 'Ocean View',
      sqFt: sqFt,
      sqM: sqM,
      about: _about,
      images: _images(photo),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    );
  }

  // Name/beds Figma theke. Size shob room e placeholder (Figma te shudhu ekta room er size ache).
  static List<RoomModel> get rooms => [
    _room(
      'Ocean Front View',
      '1 King or 2 Queen Beds',
      ImagesLink.waldorf_ocean_front_view,
    ),
    _room(
      'Deluxe Ocean Front View Room',
      '1 King or 2 Queen Beds',
      ImagesLink.waldorf_deluxe_ocean_front_view_room,
    ),
    _room(
      'Swim Up Pool Room',
      '1 King or 2 Queen Beds',
      ImagesLink.waldorf_swim_up_pool_room,
    ),
    _room(
      'Ocean Front King Suite',
      '1 King Bedroom',
      ImagesLink.waldorf_room_suits,
    ),
    _room(
      'DELUXE OCEAN FRONT 1 BEDROOM SUITE',
      '1 King Bedroom',
      ImagesLink.waldorf_specialty_suites,
    ),
    _room(
      'DELUXE OCEAN FRONT 1 BEDROOM SUITE',
      '1 King Bedroom',
      ImagesLink.waldorf_specialty_suites,
    ),
    _room(
      'DELUXE OCEAN FRONT KING SUITE',
      '1 King Bedroom',
      ImagesLink.waldorf_specialty_suites,
    ),
    _room(
      'OCEAN FRONT MASTER CORNER SUITE',
      '1 King Bedroom',
      ImagesLink.waldorf_specialty_suites,
    ),
    _room(
      'SPECIALTY SUITES',
      '1 King Bedroom',
      ImagesLink.waldorf_specialty_suites,
    ),
  ];

  // ======================================================================
  // DINING
  // ======================================================================
  static const List<ScheduleRow> _diningSchedule = [
    ScheduleRow(days: 'Everyday', hours: '06:00 PM-11:00 PM'),
  ];

  static RestaurantModel _restaurant(
      String name,
      String image, {
        String about = 'Description coming soon.',
      }) {
    return RestaurantModel(
      name: name,
      cuisine: 'Multiple Cuisine',
      about: about,
      images: [image],
      schedule: _diningSchedule,
      dressCode: 'Casual',
      showCuisineInList: false,
    );
  }

  // Chaya er text Figma theke, baki restaurant er about placeholder
  static List<RestaurantModel> get dining => [
    _restaurant(
      'Chaya',
      ImagesLink.waldorf_chaya,
      about:
      'This regal open-flame grill is inspired by the sight of live fire and the scent of salt-kissed cool ocean air. Dedicated to the delicate art of seafood preparation, the entire experience is grounded by an energetic open kitchen. Each dish incorporates an element of smoke, char, or fire – some subtle, others more overt. From bountiful raw bar presentations to whole fish grilled for two, this convivial evening restaurant celebrates the beauty of the sea and the power of flame.',
    ),
    _restaurant('Malpeque', ImagesLink.waldorf_malpeque),
    _restaurant("JA'O", ImagesLink.waldorf_jao),
    _restaurant('Peacock Alley', ImagesLink.waldorf_peacock_alley),
    _restaurant('Coco Caffe', ImagesLink.waldorf_coco_caffe),
    _restaurant(
      'Crema Maya Ice Cream',
      ImagesLink.waldorf_crema_maya_ice_cream,
    ),
  ];

  // ======================================================================
  // POOLS & WELLNESS
  // Figma te Waldorf er Pools ar Wellness screen Casa Nizuc er hubohu same
  // (nam, photo, text). Tai oi data-i reuse kora. Waldorf-specific photo pele
  // alada kore dibo.
  // ======================================================================
  static List<PoolModel> get pools => ResortAmenities.nizucPools;

  static List<WellnessSection> get wellness => ResortAmenities.nizucWellness;

  // ======================================================================
  // SCHOLARS
  // ======================================================================
  static ScholarItem get _speakerTba => ScholarItem(
    name: 'Speaker to be announced',
    summary: 'Details coming soon',
    detail: 'Details coming soon',
    comingSoon: true,
  );

  static List<ScholarItem> get scholars => [
    PeoplePlacesData.nizucScholars.first, // Rabbi Lawrence Hajioff
    _speakerTba,
    _speakerTba,
  ];
}