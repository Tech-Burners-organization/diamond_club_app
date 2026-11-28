import 'package:diamond_club/config/casa_nizuc_images.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/room_models.dart';

class RoomData {
  RoomData._();

  // ---------------- Shared placeholder text ----------------
  static const String _about =
      '1 King or 2 Queen Beds – Rollaway Bed Available upon request, Private, Furnished Terrace';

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
    'Lighted makeup mirror',
  ];

  // ---------------- Helpers ----------------
  /// Category onujayi grouped image list (RoomModel e grouped thakte hobe)
  static List<RoomImage> _gallery({
    required List<String> overview,
    required List<String> bedroom,
    required List<String> terrace,
    required List<String> bathroom,
    required List<String> kitchen,
  }) {
    return [
      for (final i in overview) RoomImage(category: 'Overview', image: i),
      for (final i in bedroom) RoomImage(category: 'Bedroom', image: i),
      for (final i in terrace) RoomImage(category: 'Terrace', image: i),
      for (final i in bathroom) RoomImage(category: 'Bathroom', image: i),
      for (final i in kitchen) RoomImage(category: 'Kitchen', image: i),
    ];
  }

  /// List ta [n] ghor ghurie dey, jate prottek room er prothom image alada hoy
  static List<String> _rotate(List<String> list, int n) {
    final k = n % list.length;
    return [...list.skip(k), ...list.take(k)];
  }

  // ======================================================================
  // THE ST. REGIS KANAI RESORT
  // ======================================================================
  static const List<String> _kanaiOverview = [
    ImagesLink.overview,
    ImagesLink.bedroom_1,
    ImagesLink.bedroom_2,
    ImagesLink.bedroom_3,
    ImagesLink.bedroom_4,
  ];

  static const List<String> _kanaiBedroom = [
    ImagesLink.bedroom_5,
    ImagesLink.bedroom_6,
    ImagesLink.bedroom_7,
  ];

  static const List<String> _kanaiBathroom = [
    ImagesLink.bathroom_one,
    ImagesLink.bathroom_two,
  ];

  static List<RoomImage> _kanaiImages(int shift) => _gallery(
    overview: _rotate(_kanaiOverview, shift),
    bedroom: _kanaiBedroom,
    terrace: const [ImagesLink.tarrace],
    bathroom: _kanaiBathroom,
    kitchen: const [ImagesLink.kitchen],
  );

  // TODO: API theke ashbe (size/feature text placeholder)
  static List<RoomModel> get kanaiRooms => [
    RoomModel(
      name: 'Deluxe Room',
      beds: '1 King or 2 Queen Beds',
      view: 'Ocean View',
      sqFt: '592 Sq Ft.',
      sqM: '55 Sq M.',
      about: _about,
      images: _kanaiImages(0),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
    RoomModel(
      name: 'Grand Luxe Plunge Pool Room',
      beds: '1 King or 2 Queen Beds',
      view: 'Ocean View',
      sqFt: '650 Sq Ft.',
      sqM: '60 Sq M.',
      about: _about,
      images: _kanaiImages(1),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
    RoomModel(
      name: 'Riviera Luxe Room',
      beds: '1 King',
      view: 'Ocean View',
      sqFt: '540 Sq Ft.',
      sqM: '50 Sq M.',
      about: '1 King Bed – Private, Furnished Terrace',
      images: _kanaiImages(2),
      bedsAndBedding: const ['1 King Bed', 'Duvet and Frette luxury linens'],
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
  ];

  // ======================================================================
  // THE EDITION RESORT
  // ======================================================================
  static List<RoomImage> _editionImages(List<String> overview) => _gallery(
    overview: overview,
    bedroom: const [
      ImagesLink.edi_bedroom_1,
      ImagesLink.edi_bedroom_2,
      ImagesLink.edi_bedroom_3,
    ],
    terrace: const [ImagesLink.tarrace_1],
    bathroom: const [ImagesLink.bathroom_1, ImagesLink.bathroom_2],
    kitchen: const [ImagesLink.kitchen_1],
  );

  // TODO: API theke ashbe (size/feature text placeholder)
  static List<RoomModel> get editionRooms => [
    RoomModel(
      name: 'Deluxe Room',
      beds: '1 King or 2 Queen Beds',
      view: 'Mangrove View',
      sqFt: '592 Sq Ft.',
      sqM: '55 Sq M.',
      about: _about,
      images: _editionImages(const [
        ImagesLink.deluxe_room,
        ImagesLink.overview_1,
        ImagesLink.overview_2,
        ImagesLink.premier_room,
      ]),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
    RoomModel(
      name: 'Premier Plunge Pool Room',
      beds: '1 King or 2 Queen Beds',
      view: 'Ocean View',
      sqFt: '650 Sq Ft.',
      sqM: '60 Sq M.',
      about: _about,
      images: _editionImages(const [
        ImagesLink.premier_room,
        ImagesLink.overview_1,
        ImagesLink.overview_2,
        ImagesLink.deluxe_room,
      ]),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
    RoomModel(
      name: 'Premier Plunge Pool Suite',
      beds: '1 King Bedroom',
      view: 'Ocean or Mangrove View',
      sqFt: '720 Sq Ft.',
      sqM: '67 Sq M.',
      about: '1 King Bedroom – Private Plunge Pool, Furnished Terrace',
      images: _editionImages(const [
        ImagesLink.overview_1,
        ImagesLink.overview_2,
        ImagesLink.deluxe_room,
        ImagesLink.premier_room,
      ]),
      bedsAndBedding: const ['1 King Bed', 'Duvet and Frette luxury linens'],
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
    RoomModel(
      name: '1 Bedroom Plunge Pool Room Suite',
      beds: '1 King Bedroom',
      view: 'Ocean or Mangrove View',
      sqFt: '780 Sq Ft.',
      sqM: '72 Sq M.',
      about: '1 King Bedroom – Private Plunge Pool, Furnished Terrace',
      images: _editionImages(const [
        ImagesLink.overview_2,
        ImagesLink.overview_1,
        ImagesLink.premier_room,
        ImagesLink.deluxe_room,
      ]),
      bedsAndBedding: const ['1 King Bed', 'Duvet and Frette luxury linens'],
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
  ];

  // ======================================================================
  // CASA NIZUC (web: dcvacations.com/.../blue/resorts/casa-nizuc/rooms/...)
  // ======================================================================
  static const List<String> _nizucBath = [
    'Shower',
    'Lighted makeup mirror',
    'Hair dryer',
    'Coat',
    'Slippers',
  ];

  /// Web e prottek room e same: Furniture, Food and drinks, Kitchen, Phones, Entertainment
  static const List<String> _nizucCommon = [
    'In-room safe (charges apply)',
    'Desk, for writing/working, power outlet',
    'Iron and ironing board',
    'Complimentary bottled water',
    'Coffee and tea service',
    'Instant hot water',
    'Minibar',
    'Mini refrigerator',
    'Plates and glasses',
    'Cordless phone, Voicemail, and Speakerphone',
    'Premium movie channels',
    'Cable/satellite',
    'CNN and ESPN',
    'Radio',
  ];

  /// Room er image: web er Room Gallery. Sob "Overview" category te
  /// (web e Bedroom/Bathroom alada kore deya nai). Prothom image = list thumbnail.
  static RoomModel _nizucRoom({
    required String name,
    required String beds,
    required String view,
    required String sqFt,
    required String sqM,
    required String about,
    required List<String> images,
    required List<String> bedsAndBedding,
    required List<String> roomFeatures,
    List<String>? bathFeatures,
  }) {
    return RoomModel(
      name: name,
      beds: beds,
      view: view,
      sqFt: sqFt,
      sqM: sqM,
      about: about,
      images: [
        for (final i in images) RoomImage(category: 'Overview', image: i),
      ],
      bedsAndBedding: bedsAndBedding,
      roomFeatures: [...roomFeatures, ..._nizucCommon],
      bathFeatures: bathFeatures ?? _nizucBath,
    );
  }

  static const List<String> _nizucBasicFeatures = [
    'With air conditioning',
    'Individual climate control',
    'Non-smoking room',
  ];

  static List<RoomModel> get nizucRooms => [
    _nizucRoom(
      name: 'Classic Guest Room',
      beds: 'Queen or Double',
      view: 'Standard View',
      sqFt: '334 Sq Ft.',
      sqM: '31 Sq M.',
      about:
      'Room, Queen or Double. Queen or Double, Mini-fridge, 31m²/334ft², Living area, Wireless Internet access (charges apply), Coffee and tea service.',
      images: const [
        CasaNizucImages.roomTwoDoubles,
        CasaNizucImages.roomKingBalcony,
      ],
      bedsAndBedding: const [
        'Maximum capacity: 2',
        'Queen or Double',
        'Extra beds are not allowed',
        'Cots are allowed: 1',
        'Quilt',
      ],
      roomFeatures: const [
        '31m²/334ft²',
        ..._nizucBasicFeatures,
        'Living area',
        'Wireless Internet access (charges apply)',
      ],
    ),
    _nizucRoom(
      name: 'Luxury Room',
      beds: '1 King',
      view: 'Partial Ocean View',
      sqFt: '398 Sq Ft.',
      sqM: '37 Sq M.',
      about:
      '1 King, partial ocean view, balcony. 1 King bed, Mini-fridge, 37m²/398ft², Living area, Wireless Internet access (charges apply), Coffee and tea service.',
      images: const [
        CasaNizucImages.roomKingBalcony,
        CasaNizucImages.roomKingBath,
      ],
      bedsAndBedding: const [
        'Maximum capacity: 2',
        '1 King',
        'Extra beds are not allowed',
        'Cots are allowed: 1',
        'Quilt',
      ],
      roomFeatures: const [
        '37m²/398ft²',
        ..._nizucBasicFeatures,
        'Living area',
        'Wireless Internet access (charges apply)',
      ],
      bathFeatures: const [
        'Lighted makeup mirror',
        'Hair dryer',
        'Coat',
        'Slippers',
      ],
    ),
    // TODO: ei room er web page (deluxe-2-double-partial-ocean-view) ami khulte pari nai.
    // Data "2 Double · Ocean View" room er moto dhore nea hoyeche. Web er sathe milay nio.
    _nizucRoom(
      name: 'Luxury Room',
      beds: '2 Double',
      view: 'Partial Ocean View',
      sqFt: '398 Sq Ft.',
      sqM: '37 Sq M.',
      about:
      '2 Double Rooms, Partial Ocean View, Balcony. 2 Double Rooms, Mini Fridge, 37m²/398ft², Living Area, Wireless Internet Access (charges apply), Coffee and Tea Service.',
      images: const [CasaNizucImages.roomTwoDoubles],
      bedsAndBedding: const [
        'Maximum capacity: 4',
        '2 Double',
        'Extra beds are not allowed',
        'Cots are allowed: 1',
        'Quilt',
      ],
      roomFeatures: const [
        '37m²/398ft²',
        ..._nizucBasicFeatures,
        'Outdoor spaces: balcony (1)',
        'Living area',
        'Wireless Internet access (charges apply)',
      ],
    ),
    _nizucRoom(
      name: 'Luxury Room',
      beds: '1 King',
      view: 'Ocean View',
      sqFt: '398 Sq Ft.',
      sqM: '37 Sq M.',
      about:
      '1 King, ocean view, balcony. 1 King bed, Mini-fridge, 37m²/398ft², Living area, Wireless Internet access (charges apply), Coffee and tea service.',
      images: const [
        CasaNizucImages.roomKingBath,
        CasaNizucImages.roomKingBalcony,
      ],
      bedsAndBedding: const [
        'Maximum capacity: 2',
        '1 King',
        'Extra beds are not allowed',
        'Cribs are not allowed',
        'Quilt',
      ],
      roomFeatures: const [
        '37m²/398ft²',
        ..._nizucBasicFeatures,
        'Outdoor spaces: balcony (1)',
        'Living area',
        'Wireless Internet access (charges apply)',
      ],
    ),
    _nizucRoom(
      name: 'Luxury Room',
      beds: '2 Double',
      view: 'Ocean View',
      sqFt: '398 Sq Ft.',
      sqM: '37 Sq M.',
      about:
      '2 Double Rooms, Sea View, Balcony. 2 Double Rooms, Mini Fridge, 37m²/398ft², Living Area, Wireless Internet Access (charges apply), Coffee and Tea Service.',
      images: const [CasaNizucImages.roomTwoDoubles],
      bedsAndBedding: const [
        'Maximum capacity: 4',
        '2 Double',
        'Extra beds are not allowed',
        'Cots are allowed: 1',
        'Quilt',
      ],
      roomFeatures: const [
        '37m²/398ft²',
        ..._nizucBasicFeatures,
        'Outdoor spaces: balcony (1)',
        'Living area',
        'Wireless Internet access (charges apply)',
      ],
    ),
    _nizucRoom(
      name: '1 Bedroom Junior Suite',
      beds: '1 King, Sofa bed',
      view: 'Partial Ocean View',
      sqFt: '613 Sq Ft.',
      sqM: '57 Sq M.',
      about:
      '1 King bed, sofa bed, partial ocean view, balcony. 1 King bed, sofa bed, mini-fridge, 57m²/613ft², separate living room, wireless internet access (charges apply), coffee and tea service.',
      images: const [
        CasaNizucImages.roomSuiteLiving,
        CasaNizucImages.roomKingBalcony,
      ],
      bedsAndBedding: const [
        'Maximum capacity: 4',
        '1 King',
        'Sofa bed',
        'Extra beds are allowed: 1',
        'Cots are allowed: 1',
        'Quilt',
      ],
      roomFeatures: const [
        '57m²/613ft²',
        ..._nizucBasicFeatures,
        'Outdoor spaces: balcony (2)',
        'Separate living room',
        'Couch',
        'Wireless Internet access (charges apply)',
      ],
    ),
    // TODO: ei room er web page (master-1-bedroom-suite-ocean-view) ami khulte pari nai.
    // Data "Oceanfront" Master suite er moto dhore nea hoyeche. Web er sathe milay nio.
    _nizucRoom(
      name: 'Master 1 Bedroom Suite',
      beds: '1 King, Sofa bed',
      view: 'Ocean View',
      sqFt: '785 Sq Ft.',
      sqM: '73 Sq M.',
      about:
      '1 bedroom suite, 1 king bed, sofa bed, ocean view, corner room. 1 King, sofa bed, Mini fridge, 73m²/785ft², Separate living room, Complimentary wireless internet access, Coffee and tea service.',
      images: const [
        CasaNizucImages.roomSuiteLiving,
        CasaNizucImages.roomKingBalcony,
      ],
      bedsAndBedding: const [
        'Maximum capacity: 4',
        '1 King',
        'Sofa bed',
        'Extra beds are allowed: 1',
        'Cots are allowed: 1',
        'Quilt',
      ],
      roomFeatures: const [
        '73m²/785ft²',
        ..._nizucBasicFeatures,
        'Outdoor spaces: balcony (2)',
        'Separate living room',
        'Couch',
        'Complimentary wireless Internet access',
      ],
    ),
    _nizucRoom(
      name: 'Master 1 Bedroom Suite',
      beds: '1 King, Sofa bed',
      view: 'Oceanfront',
      sqFt: '785 Sq Ft.',
      sqM: '73 Sq M.',
      about:
      '1 bedroom suite, 1 king bed, sofa bed, oceanfront, corner room. 1 King, sofa bed, Mini fridge, 73m²/785ft², Separate living room, Complimentary wireless internet access, Coffee and tea service.',
      images: const [
        CasaNizucImages.roomSuiteLiving,
        CasaNizucImages.roomKingBalcony,
      ],
      bedsAndBedding: const [
        'Maximum capacity: 4',
        '1 King',
        'Sofa bed',
        'Extra beds are allowed: 1',
        'Cots are allowed: 1',
        'Quilt',
      ],
      roomFeatures: const [
        '73m²/785ft²',
        ..._nizucBasicFeatures,
        'Outdoor spaces: balcony (2)',
        'Separate living room',
        'Couch',
        'Complimentary wireless Internet access',
      ],
    ),
    _nizucRoom(
      name: 'Nizuc 2 Bedroom Signature Suite',
      beds: 'Bedroom 1: 1 King · Bedroom 2: 2 Double',
      view: 'Ocean View',
      sqFt: '1,001 Sq Ft.',
      sqM: '93 Sq M.',
      about:
      'Signature Suite with 2 bedrooms, ocean view, balcony. Bedroom 1: 1 King, Bedroom 2: 2 Double, sofa bed, Bathrooms: 2, Mini-fridge, 93m²/1001ft², Separate living room, Complimentary wireless internet access, Coffee and tea service.',
      images: const [
        CasaNizucImages.roomSuiteLiving,
        CasaNizucImages.roomTwoDoubles,
        CasaNizucImages.roomKingBalcony,
      ],
      bedsAndBedding: const [
        'Maximum capacity: 6',
        'Bedroom 1: 1 King',
        'Bedroom 2: 2 Double',
        'Sofa bed',
        'Extra beds are allowed: 1',
        'Cots are allowed: 1',
        'Quilt',
      ],
      roomFeatures: const [
        '93m²/1001ft²',
        ..._nizucBasicFeatures,
        'Outdoor spaces: balcony (3)',
        'Separate living room',
        'Couch',
        'Complimentary wireless Internet access',
      ],
      bathFeatures: const [
        'Bathrooms: 2',
        'Shower',
        'Lighted makeup mirror',
        'Hair dryer',
        'Coat',
        'Slippers',
      ],
    ),
  ];

  // ======================================================================
  // DEFAULT (Park Hyatt, Waldorf: jotokkhon real image na ashe, placeholder)
  // ======================================================================
  static const List<String> _pool = [
    ImagesLink.exploreHero,
    ImagesLink.eventsHero,
    ImagesLink.servicePassover,
    ImagesLink.serviceCasaNizuc,
    ImagesLink.serviceWeddings,
    ImagesLink.servicePrivate,
    ImagesLink.programReserve,
    ImagesLink.programGuettaway,
    ImagesLink.programDiamondBlue,
  ];

  static List<RoomImage> _placeholderImages(int shift) {
    String p(int i) => _pool[(i + shift) % _pool.length];

    return _gallery(
      overview: [for (int i = 0; i < 5; i++) p(i)],
      bedroom: [p(5), p(6), p(7)],
      terrace: [p(8)],
      bathroom: [p(0), p(1)],
      kitchen: [p(2)],
    );
  }

  static List<RoomModel> get defaultRooms => [
    RoomModel(
      name: 'Deluxe Room',
      beds: '1 King or 2 Queen Beds',
      view: 'Ocean View',
      sqFt: '592 Sq Ft.',
      sqM: '55 Sq M.',
      about: _about,
      images: _placeholderImages(0),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
    RoomModel(
      name: 'Grand Luxe Room',
      beds: '1 King or 2 Queen Beds',
      view: 'Ocean View',
      sqFt: '650 Sq Ft.',
      sqM: '60 Sq M.',
      about: _about,
      images: _placeholderImages(3),
      bedsAndBedding: _bedding,
      beddingNote: '*Rollaway Bed Available upon Request',
      roomFeatures: _roomFeatures,
      bathFeatures: _bathFeatures,
    ),
  ];
}