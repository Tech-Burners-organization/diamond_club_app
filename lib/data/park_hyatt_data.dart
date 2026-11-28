import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/data/models/dining_models.dart';
import 'package:diamond_club/data/models/room_models.dart';

/// Park Hyatt Riviera Maya er data (Diamond Club Gold).
/// TODO: API ready hole ei file API response diye replace hobe.
class ParkHyattData {
  ParkHyattData._();

  // ======================================================================
  // ROOMS & SUITES (group heading shoho)
  // ======================================================================
  static const String _about =
      'Live out your Mexico dreams in this spacious 81-square-meter, residence-style suite, with a plush king bed in the private bedroom and a separate open-plan living area with a sofa, serene ocean views, a private furnished terrace with pool and elevated amenities throughout.';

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
    'Luxury bath amenities',
    'Separate bathtub and shower',
    'Double vanities',
  ];

  // Figma te shob room e ekoi photo set. Overview mosaic e 5 ta, tai "+1" dekhabe.
  static List<RoomImage> get _images => [
    RoomImage(category: 'Overview', image: ImagesLink.park_deluxe_room),
    RoomImage(category: 'Overview', image: ImagesLink.park_all_room),
    RoomImage(category: 'Overview', image: ImagesLink.park_bedroom),
    RoomImage(category: 'Overview', image: ImagesLink.park_bathroom_1),
    RoomImage(category: 'Overview', image: ImagesLink.park_tarrace),
    RoomImage(category: 'Bedroom', image: ImagesLink.park_bedroom),
    RoomImage(category: 'Bedroom', image: ImagesLink.park_all_room),
    RoomImage(category: 'Bathroom', image: ImagesLink.park_bathroom_1),
    RoomImage(category: 'Bathroom', image: ImagesLink.park_bathroom_2),
    RoomImage(category: 'Terrace', image: ImagesLink.park_tarrace),
  ];

  static RoomModel _room(
      String group,
      String name,
      String beds,
      String view,
      ) {
    return RoomModel(
      group: group,
      name: name,
      beds: beds,
      view: view,
      // Figma te shudhu Deluxe King Suite er size ache (871 / 81), baki placeholder
      sqFt: '871 Sq Ft.',
      sqM: '81 Sq M.',
      about: _about,
      images: _images,
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    );
  }

  static const String _rooms = 'ROOMS';
  static const String _deluxe = 'DELUXE SUITES';
  static const String _premium = 'PREMIUM SUITES';

  static List<RoomModel> get rooms => [
    _room(_rooms, 'King room', '1 king bed', ''),
    _room(_rooms, 'Queen room', '1 king bed', ''),
    _room(_rooms, 'Ocean view king', '1 king bed', 'ocean view'),
    _room(
      _rooms,
      'Ocean view king, private pool',
      '1 king bed',
      'ocean view · private pool',
    ),
    _room(
      _deluxe,
      'Plunge pool deluxe suite',
      '1 king bed suite',
      'ocean view · Plunge pool',
    ),
    _room(
      _deluxe,
      'Private pool deluxe suite',
      '1 king bed suite',
      'ocean view · Private pool',
    ),
    _room(
      _premium,
      'Plunge pool premium suite',
      '1 king bed suite',
      'ocean view · plunge pool',
    ),
    _room(
      _premium,
      'Private pool premium suite',
      '1 king bed suite',
      'ocean view · Private pool',
    ),
    _room(_premium, 'Penthouse suite', '', 'ocean view · plunge pool'),
  ];

  // ======================================================================
  // DINING
  // ======================================================================
  static RestaurantModel _restaurant(
      String name,
      String image, {
        String about = 'Description coming soon.',
        List<ScheduleRow>? schedule,
      }) {
    return RestaurantModel(
      name: name,
      cuisine: 'Multiple Cuisine',
      about: about,
      images: [image],
      schedule: schedule ??
          const [ScheduleRow(days: 'Everyday', hours: '11:00 AM-11:00 PM')],
      dressCode: 'Casual',
      showCuisineInList: false,
    );
  }

  // IK'AL er text Figma theke, baki restaurant er about placeholder
  static List<RestaurantModel> get dining => [
    _restaurant(
      "IK'AL",
      ImagesLink.park_ik_al,
      about:
      'Enjoy coastal flavors with an ocean breeze at our vibrant beachfront restaurant, along with tropical cocktails and curated wines by the glass for a refined, yet casual outing. Think fresh seafood, local ingredients and Yucatecan flavors for an exciting, easy dining experience.',
    ),
    _restaurant(
      'Patisserie Market and Café',
      ImagesLink.park_patisserie_market,
    ),
    _restaurant('Bruma Woodfire', ImagesLink.park_bruma_woodfire),
    _restaurant('Alchemia', ImagesLink.park_alchemia),
  ];

  // ======================================================================
  // POOLS & BEACH
  // ======================================================================
  static const String _poolAbout =
      'Each pool is designed to create a luxurious and serene atmosphere. Relax in the hammocks and bask in the warm sun while savoring delicious food or a specialty cocktail.';

  static PoolModel _pool(String name, String location, List<String> images) {
    return PoolModel(
      name: name,
      location: location,
      locationDetail: 'Outdoor',
      about: _poolAbout,
      images: images,
      schedule: const [
        ScheduleRow(days: 'Mon, Wed, Fri-Sun', hours: '5:30 PM-11:00 PM'),
      ],
    );
  }

  // Prottek pool er details e nijer photo prothome, tarpor baki duto
  static List<PoolModel> get pools => [
    _pool('Infinity Panoramic Pool', 'Outdoor', [
      ImagesLink.park_panoramic_pool,
      ImagesLink.park_pool_bar,
      ImagesLink.park_infinity_pool,
    ]),
    _pool('Pool Bar', 'Pool', [
      ImagesLink.park_pool_bar,
      ImagesLink.park_panoramic_pool,
      ImagesLink.park_infinity_pool,
    ]),
    _pool('Infinity Panoramic Pool', 'Outdoor', [
      ImagesLink.park_infinity_pool,
      ImagesLink.park_panoramic_pool,
      ImagesLink.park_pool_bar,
    ]),
  ];

  // ======================================================================
  // WELLNESS & FITNESS (Figma te "The Spa" section nei, shudhu duto tab)
  // ======================================================================
  static const String _classDesc =
      'Yoga classes, meditation, wellness workshops, and fitness classes.';

  static WellnessItem _item(
      String title,
      String description,
      String image, {
        String location = 'Indoor',
      }) {
    return WellnessItem(
      title: title,
      description: description,
      image: image,
      detail: PoolModel(
        name: title,
        location: location,
        locationDetail: location,
        about: description,
        images: [image],
        schedule: const [
          ScheduleRow(days: 'Mon-Sun', hours: '09:00 AM-07:00 PM'),
        ],
      ),
    );
  }

  static List<WellnessSection> get wellness => [
    WellnessSection(
      title: 'Wellness Deck',
      items: [
        _item(
          'Salt & Soul Yoga',
          _classDesc,
          ImagesLink.soul_yoga,
          location: 'Beach',
        ),
        _item(
          'Rituals',
          'Drawn from ancient traditions, our spa rituals are designed to restore balance and calm.',
          ImagesLink.rituals,
        ),
        _item(
          'Meditation',
          _classDesc,
          ImagesLink.meditation,
          location: 'Beach',
        ),
      ],
    ),
    WellnessSection(
      title: 'Fitness Center',
      items: [
        _item(
          'Fitness',
          'Stay active with our daily fitness classes, ranging from exercise classes to guided workouts.',
          ImagesLink.park_fitness,
        ),
      ],
    ),
  ];

  // ======================================================================
  // SPA (Resort Details er Spa tile)
  // ======================================================================
  static PoolModel get spa => PoolModel(
    name: 'Spa',
    location: 'Indoor',
    locationDetail: 'Indoor',
    about:
    'The spa offers hydrotherapy pools, a Turkish hammam, steam and chromotherapy treatment, massages, facials, a wellness deck, beauty salon, and a fitness center.',
    images: const [ImagesLink.park_spa, ImagesLink.park_spa_2],
    schedule: const [
      ScheduleRow(days: 'Mon-Sun', hours: '8:00 AM-11:00 PM'),
    ],
  );
}