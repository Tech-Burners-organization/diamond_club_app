import 'package:diamond_club/config/casa_nizuc_images.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/data/models/dining_models.dart';

/// Resort-wise Dining, Pools, Wellness data.
/// TODO: API ready hole ei pura file API response diye replace hobe.
class ResortAmenities {
  ResortAmenities._();

  // ======================================================================
  // DINING
  // ======================================================================
  static const List<ScheduleRow> _diningSchedule = [
    ScheduleRow(days: 'Mon, Wed, Fri-Sun', hours: '5:30 PM-11:00 PM'),
    ScheduleRow(days: 'Tue, Thu', hours: 'Closed', closed: true),
  ];

  static RestaurantModel _restaurant(
      String name,
      String cuisine,
      List<String> images, {
        String about = 'Description coming soon.',
        List<ScheduleRow>? schedule,
        String dressCode = 'Casual',
      }) {
    return RestaurantModel(
      name: name,
      cuisine: cuisine,
      about: about,
      images: images,
      schedule: schedule ?? _diningSchedule,
      dressCode: dressCode,
    );
  }

  // The St. Regis Kanai Resort
  static List<RestaurantModel> get kanaiDining => [
    _restaurant("KI'IS Fine Fusion", 'Other', [ImagesLink.fine_fusion]),
    _restaurant("SO'OL - Steak House", 'Seafood', [ImagesLink.steak_house]),
    _restaurant('Pool Bar', 'Mediterranean', [ImagesLink.pool_bar]),
    _restaurant('Lobby Bar', 'Multiple cuisines', [ImagesLink.lobby_bar]),
    _restaurant(
      'Toro',
      'Latin American',
      [ImagesLink.toro],
      about:
      'Dine amidst an eclectic, well-appointed residential environment at Toro restaurant. This bespoke dining venue invites guests to sample dishes reflecting the spirit of Mexico and Latin America under the direction of Chef Richard Sandoval.',
    ),
  ];

  // The Edition Resort
  static List<RestaurantModel> get editionDining => [
    _restaurant("KI'IS Fine Fusion", 'Other', [ImagesLink.fine_fusion]),
    _restaurant("SO'OL - Steak House", 'Seafood', [ImagesLink.steak_house]),
    _restaurant('Pool Bar', 'Mediterranean', [ImagesLink.pool_bar]),
    _restaurant(
      'Kitchen Restaurant',
      'Multiple cuisines',
      [ImagesLink.lobby_bar],
    ),
    _restaurant(
      'Mexican Cantina',
      'Multiple cuisines',
      [ImagesLink.mexican_cantina],
    ),
    _restaurant(
      'Soul Smoke & Grill',
      'Multiple cuisines',
      [ImagesLink.smokers],
    ),
    _restaurant('Pizza', 'Multiple cuisines', [ImagesLink.pizza]),
    // TODO: Coco Cafe ar Cremo Ice Cream er photo ekhono pai ni (placeholder)
    _restaurant('Coco Cafe', 'Multiple cuisines', [ImagesLink.pool_bar]),
    _restaurant(
      'Cremo Ice Cream',
      'Multiple cuisines',
      [ImagesLink.pool_bar],
    ),
  ];

  /// Casa Nizuc: nam, description, dress code ar image web er restaurant page theke.
  /// Web e restaurant er hours nai, tai schedule khali. "Serves" model e nai,
  /// tai about er niche likhe dilam. Cuisine label ami description dekhe diyechi.
  static List<RestaurantModel> get nizucDining => [
    _restaurant(
      'Mayim',
      'International',
      [CasaNizucImages.diningMayim],
      about:
      'It is about reconnecting with the origin. Have breakfast, lunch, and dinner with the silent jungle. It is not an ordinary buffet, it is an altar of wood and water, an immersive experience where the cuisine is designed to put your soul at peace.\n\nServes: Breakfast, lunch and dinner',
      schedule: const <ScheduleRow>[],
      dressCode: 'Casual',
    ),
    _restaurant(
      'Âshân',
      'Steakhouse',
      [CasaNizucImages.diningAshan],
      about:
      'The Temple of Taste. Experience premium steaks with perfect texture and smoky flavors in a natural Eden. Nature and cuisine intertwine here for an unforgettable sensory journey. Enjoy to the last bite!\n\nServes: Lunch and dinner',
      schedule: const <ScheduleRow>[],
      dressCode: 'Formal',
    ),
    _restaurant(
      'Zait',
      'Mediterranean',
      [CasaNizucImages.diningZait, CasaNizucImages.diningZaitTerrace],
      about:
      'Zait is an ode to the essential, a Mediterranean house that has left the earth behind, and now inhabits the sky. Every meal is a journey between the terrestrial and the celestial. A simple, tasteful banquet, served where Mediterranean meets divine.\n\nServes: Lunch and dinner',
      schedule: const <ScheduleRow>[],
      dressCode: 'Formal',
    ),
    _restaurant(
      'Noam',
      'Coffee House',
      [CasaNizucImages.diningNoam],
      about:
      'Every coffee is an artisanal ritual. Awaken your senses with aromas of roasted beans. In this sensory depth, you will find a unique sweetness and delicacy among textures and temperatures.\n\nServes: Breakfast, lunch and dinner',
      schedule: const <ScheduleRow>[],
      dressCode: 'Casual',
    ),
    _restaurant(
      'Ofek',
      'Rooftop Cocktail Lounge',
      [CasaNizucImages.diningOfek],
      about:
      'Ofek is a space that inspires the art of soaring above the clouds, serving cocktails meticulously crafted with tropical fruits, fresh botanicals, and light-bodied spirits.',
      schedule: const <ScheduleRow>[],
      dressCode: 'Casual',
    ),
    _restaurant(
      'Mussa',
      'Lobby Bar',
      [CasaNizucImages.diningMussa],
      about:
      'Where time stands still. Discover the peace of your intended destination. Our cocktails tell unique stories, harmonizing with the clouds, the ocean, and the mangroves. The ideal backdrop for beginning your next memorable journey.',
      schedule: const <ScheduleRow>[],
      dressCode: 'Casual',
    ),
    // Web e ei restaurant e dress code nai, tai khali
    _restaurant(
      'Grand Ballroom – Yom Tov Dining',
      'Yom Tov Dining',
      [CasaNizucImages.diningGrandBallroom],
      about:
      'Celebrate Yom Tov with elegant holiday dinners in our beautiful Grand Ballroom, featuring exceptional gourmet cuisine, attentive service, and a warm, festive atmosphere for family and friends.',
      schedule: const <ScheduleRow>[],
      dressCode: '',
    ),
  ];

  // ======================================================================
  // POOLS
  // ======================================================================
  static const String _poolAbout =
      'Each pool is designed to create a luxurious and serene atmosphere. Relax in the hammocks and bask in the warm sun while savoring delicious food or a specialty cocktail.';

  static const List<ScheduleRow> _poolSchedule = [
    ScheduleRow(days: 'Mon, Wed, Fri-Sun', hours: '5:30 PM-11:00 PM'),
  ];

  static PoolModel _pool(
      String name,
      String location,
      List<String> images, {
        String? locationDetail,
      }) {
    return PoolModel(
      name: name,
      location: location,
      locationDetail: locationDetail ?? location,
      about: _poolAbout,
      images: images,
      schedule: _poolSchedule,
    );
  }

  // The St. Regis Kanai Resort
  static List<PoolModel> get kanaiPools => [
    _pool('Cabanas', 'Beach', [ImagesLink.cabanas]),
    _pool(
      'Family Pool',
      'Outdoor, On Property',
      [
        ImagesLink.family_pool,
        ImagesLink.family_pool_2,
        ImagesLink.st_main_pool,
        ImagesLink.whirlpool,
      ],
      locationDetail: 'Beach',
    ),
    // TODO: Serenity Pool er alada photo ekhono pai ni (placeholder)
    _pool(
      'Serenity Pool',
      'Outdoor, On Property',
      [ImagesLink.family_pool_2],
    ),
    _pool('Main Pool', 'Outdoor, On Property', [ImagesLink.st_main_pool]),
    _pool(
      'Whirlpool',
      'At the Family Pool Area',
      [ImagesLink.whirlpool],
    ),
  ];

  // The Edition Resort
  static List<PoolModel> get editionPools => [
    _pool('Main Pool', 'Outdoor', [ImagesLink.edi_main_pool]),
    _pool(
      "SO'OL Beach Club Pool",
      'Beach',
      [ImagesLink.beach_club_pool],
    ),
    _pool('Lagoon Pool', 'Outdoor', [ImagesLink.lagoon_pool]),
  ];

  /// Casa Nizuc er pool. Web er pool details page theke:
  /// type -> location (list e), location -> locationDetail (details e).
  /// Web e Features alada list, tai about er niche likhe dilam.
  /// Web e hours nai, tai schedule khali.
  static PoolModel _nizucPool({
    required String name,
    required String type,
    required String location,
    required String about,
    required List<String> images,
    List<String> features = const [],
  }) {
    final aboutText = features.isEmpty
        ? about
        : '$about\n\nFeatures:\n${features.map((f) => '• $f').join('\n')}';

    return PoolModel(
      name: name,
      location: type,
      locationDetail: location,
      about: aboutText,
      images: images,
      schedule: const <ScheduleRow>[],
    );
  }

  // Casa Nizuc: web er Pools & Beach (El Eden, Ofek Pool, Cabanas, Whirlpool, Water Slide)
  static List<PoolModel> get nizucPools => [
    _nizucPool(
      name: 'El Eden',
      type: 'Outdoor, on property',
      location: 'Outdoor. On property',
      about:
      'Outdoor pool on the property, with a children\'s pool, a swim-up bar and a lifeguard on duty. The pool is heated and towels are provided.',
      features: const [
        'Children\'s pool',
        'Lifeguard on duty',
        'Pool heated',
        'Swim-up bar',
        'Towels provided',
      ],
      images: const [
        CasaNizucImages.gallery31,
        CasaNizucImages.pool,
        CasaNizucImages.gallery30,
        CasaNizucImages.gallery19,
      ],
    ),
    _nizucPool(
      name: 'Ofek Pool',
      type: 'Outdoor, on property',
      location: 'Outdoor. On property',
      about:
      'Adult-only infinity pool on the property, heated, with a lifeguard on duty and towels provided.',
      features: const [
        'Adult-only pool',
        'Infinity pool',
        'Pool heated',
        'Lifeguard on duty',
        'Towels provided',
      ],
      images: const [
        CasaNizucImages.gallery28,
        CasaNizucImages.gallery29,
        CasaNizucImages.diningOfek,
      ],
    ),
    _nizucPool(
      name: 'Cabanas',
      type: 'Cabanas & Palapas',
      location: 'Pool',
      about:
      'Rediscover peace in our cozy Cabanas & Palapas, designed for ultimate relaxation. Whether it’s a weekend getaway or a quiet retreat, paradise is now within reach.',
      images: const [CasaNizucImages.gallery30],
    ),
    _nizucPool(
      name: 'Whirlpool',
      type: 'Whirlpool',
      location: 'Eden Pool',
      about: 'A whirlpool at the Eden pool, included with your stay.',
      images: const [CasaNizucImages.gallery31],
    ),
    _nizucPool(
      name: 'Water Slide',
      type: 'Water slide',
      location: 'Pool',
      about: 'A water slide, included with your stay.',
      images: const [CasaNizucImages.gallery31],
    ),
  ];

  // ======================================================================
  // WELLNESS & FITNESS
  // ======================================================================
  static const String _classDesc =
      'Yoga classes, meditation, wellness workshops, and fitness classes.';

  static const String _spaAbout =
      'The spa offers hydrotherapy pools, a Turkish hammam, steam and chromotherapy treatment, massages, facials, a wellness deck, beauty salon, and a fitness center.';

  static WellnessItem _item(
      String title,
      String description,
      String image, {
        String location = 'Indoor',
        String? about,
        String hours = '09:00 AM-07:00 PM',
      }) {
    return WellnessItem(
      title: title,
      description: description,
      image: image,
      detail: PoolModel(
        name: title,
        location: location,
        locationDetail: location,
        about: about ?? description,
        images: [image],
        schedule: [
          ScheduleRow(days: 'Mon-Sun', hours: hours),
        ],
      ),
    );
  }

  static WellnessItem get _athleticClub => _item(
    'Athletic Club',
    'Stay active with our daily fitness classes, ranging from exercise classes to guided workouts.',
    ImagesLink.athletic_club,
  );

  // The St. Regis Kanai Resort (Spa alada tile, tai "The Spa" section nei)
  static List<WellnessSection> get kanaiWellness => [
    WellnessSection(
      title: 'Wellness Deck',
      items: [
        _item('Salt & Soul Yoga', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item(
          'Soak Rituals',
          'Indulge in a private wellness experience with our Soak Ritual.',
          ImagesLink.soak_rituals,
        ),
        _item('Meditation', _classDesc, ImagesLink.meditation,
            location: 'Beach'),
        _item('Rola Spin Classes', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item('Hit - Pilates - Zumba', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item('Latin Dance Classes', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item('Aqua Zumba', _classDesc, ImagesLink.soul_yoga,
            location: 'Pool'),
      ],
    ),
    WellnessSection(title: 'Fitness Center', items: [_athleticClub]),
  ];

  // The Edition Resort
  static List<WellnessSection> get editionWellness => [
    WellnessSection(
      title: 'The Spa',
      items: [
        _item('Spa', _spaAbout, ImagesLink.spa_wellness),
        _item(
          'Beauty Salon',
          'Detoxify, relax, and rejuvenate as the soothing steam restores your skin and spirit.',
          ImagesLink.beauty_salon,
        ),
        _item(
          'Body Treatments',
          'Our body rituals offer a journey of renewal through time-honored techniques and natural ingredients.',
          ImagesLink.body_treatments,
          about: _spaAbout,
        ),
      ],
    ),
    WellnessSection(
      title: 'Wellness Deck',
      items: [
        _item('Salt & Soul Yoga', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item('Rola Spin Classes', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item('Hit - Pilates - Zumba', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item('Latin Dance Classes', _classDesc, ImagesLink.soul_yoga,
            location: 'Beach'),
        _item('Aqua Zumba', _classDesc, ImagesLink.soul_yoga,
            location: 'Pool'),
        _item(
          'Rituals',
          'Drawn from ancient traditions, our spa rituals are designed to restore balance and calm.',
          ImagesLink.rituals,
        ),
        _item('Meditation', _classDesc, ImagesLink.meditation,
            location: 'Beach'),
      ],
    ),
    WellnessSection(title: 'Fitness Center', items: [_athleticClub]),
  ];

  // Casa Nizuc: web e "Wellness & Fitness" e 3ta tab (Wellness Center, Fitness Studio, Dribblers)
  // ar ekta image. Web er text pele description gulo replace hobe.
  static List<WellnessSection> get nizucWellness => [
    WellnessSection(
      title: 'Wellness & Fitness',
      items: [
        _item(
          'Wellness Center',
          'Description coming soon.',
          CasaNizucImages.gallery27,
        ),
        _item(
          'Fitness Studio',
          'Description coming soon.',
          CasaNizucImages.gallery27,
        ),
        _item(
          'Dribblers',
          'Description coming soon.',
          CasaNizucImages.gallery27,
        ),
      ],
    ),
  ];
}