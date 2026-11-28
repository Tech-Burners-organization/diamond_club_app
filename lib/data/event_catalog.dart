import 'package:diamond_club/config/casa_nizuc_images.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/config/reserve_images.dart';
import 'package:diamond_club/data/casa_nizuc_data.dart';
import 'package:diamond_club/data/models/content_models.dart';
import 'package:diamond_club/data/models/event_detail_models.dart';
import 'package:diamond_club/data/park_hyatt_data.dart';
import 'package:diamond_club/data/people_places_data.dart';
import 'package:diamond_club/data/reserve_data.dart';
import 'package:diamond_club/data/reserve_dining_data.dart';
import 'package:diamond_club/data/reserve_pools_data.dart';
import 'package:diamond_club/data/reserve_rooms_data.dart';
import 'package:diamond_club/data/reserve_wellness_data.dart';
import 'package:diamond_club/data/resort_amenities.dart';
import 'package:diamond_club/data/room_data.dart';
import 'package:diamond_club/data/waldorf_data.dart';

/// Event Details screen er data. Tin ta event: Reserve, Gold (Guettaway), Blue.
/// TODO: API ready hole ei pura file API response diye replace hobe.
class EventCatalog {
  EventCatalog._();

  /// Gold ar Blue er stay card ratio (Figma: 339 x 173)
  static const double _wideStayRatio = 339 / 173;

  static const String _screenSubtitle = 'Our most exclusive Passover experience';

  static const List<String> _pool = [
    ImagesLink.programReserve,
    ImagesLink.kanai_resort,
    ImagesLink.edition_resort,
    ImagesLink.entertainment,
    ImagesLink.kid_program,
    ImagesLink.scholars,
    ImagesLink.chefs,
    ImagesLink.kosher_supervision,
    ImagesLink.attractions,
  ];

  /// St. Regis Kanai Resort er tile image (label -> image). Web er moto.
  /// Dining tile er image web er page e pai ni, tai age er-ta.
  static const Map<String, String> _stRegisTileImages = {
    'Rooms & Suits': ReserveImages.stRegisRooms,
    'Dining': ImagesLink.dining,
    'Pools & Beach': ReserveImages.stRegisPools,
    'Wellness & Fitness': ReserveImages.stRegisWellness,
    'Spa': ReserveImages.stRegisSpa,
    'Gallery': ReserveImages.stRegisGallery,
  };

  /// The Edition Resort er tile image (label -> image). Web er moto.
  static const Map<String, String> _editionTileImages = {
    'Rooms & Suits': ReserveImages.editionRooms,
    'Dining': ImagesLink.edi_dining,
    'Pools & Beach': ReserveImages.editionPools,
    'Spa': ReserveImages.editionSpa,
    'Wellness & Fitness': ReserveImages.editionWellness,
    'Gallery': ReserveImages.editionGallery,
  };

  /// Waldorf Astoria Riviera Maya er tile image (label -> image)
  static const Map<String, String> _waldorfTileImages = {
    'Rooms & Suits': ImagesLink.waldorf_room_suits,
    'Dining': ImagesLink.waldorf_dining,
    'Pools & Beach': ImagesLink.waldorf_pool_beach,
    'Wellness & Fitness': ImagesLink.waldorf_wellness,
    'Gallery': ImagesLink.waldorf_gallery,
  };

  /// Park Hyatt Riviera Maya er tile image (label -> image)
  static const Map<String, String> _parkHyattTileImages = {
    'Rooms & Suits': ImagesLink.park_room_shits,
    'Dining': ImagesLink.park_dining,
    'Pools & Beach': ImagesLink.park_pool_beach,
    'Spa': ImagesLink.park_spa,
    'Wellness & Fitness': ImagesLink.park_wellness,
    'Gallery': ImagesLink.park_gallery,
  };

  /// Casa Nizuc er tile image (label -> image). Web er "Discover Casa Nizuc" section er moto.
  static const Map<String, String> _nizucTileImages = {
    'Rooms & Suits': CasaNizucImages.roomKingBalcony,
    'Dining': CasaNizucImages.diningMayim,
    'Pools & Beach': CasaNizucImages.pool,
    'Wellness & Fitness': CasaNizucImages.gallery27,
    'Gallery': CasaNizucImages.gallery00,
  };

  // St. Regis: Spa Wellness er pore (Figma order)
  static const List<String> _reserveTiles = [
    'Rooms & Suits',
    'Dining',
    'Pools & Beach',
    'Wellness & Fitness',
    'Spa',
    'Gallery',
  ];

  // Edition ar Park Hyatt: Spa Wellness er age (Figma order)
  static const List<String> _editionTiles = [
    'Rooms & Suits',
    'Dining',
    'Pools & Beach',
    'Spa',
    'Wellness & Fitness',
    'Gallery',
  ];

  // Waldorf Astoria ar Casa Nizuc: Spa nei (Figma order)
  static const List<String> _goldTiles = [
    'Rooms & Suits',
    'Dining',
    'Pools & Beach',
    'Wellness & Fitness',
    'Gallery',
  ];

  /// Resort tile gulo toiri kore.
  /// - [images] te label thakle oi image
  /// - na thakle [fallback] (resort er nijer image, placeholder)
  /// - [fallback] o na thakle _pool theke
  static List<ImageTile> _tiles(
      List<String> labels,
      int shift, {
        Map<String, String>? images,
        String? fallback,
      }) {
    return List.generate(
      labels.length,
          (i) => ImageTile(
        label: labels[i],
        image: images?[labels[i]] ??
            fallback ??
            _pool[(i + shift) % _pool.length],
      ),
    );
  }

  /// Reserve er "Program" + "Dining" section (web: Entertainment, Kids Program,
  /// Scholars & Cantor, Celebrity Chefs, Kosher Supervision)
  static List<ImageTile> get _reserveExperiences => [
    ImageTile(
      label: 'Entertainment',
      image: ReserveImages.programEntertainment,
    ),
    ImageTile(label: 'Kids Program', image: ReserveImages.programKids),
    ImageTile(
      label: 'Scholars & Cantor',
      image: ReserveImages.programScholars,
    ),
    ImageTile(label: 'Celebrity Chefs', image: ReserveImages.chefRogoff),
    ImageTile(
      label: 'Kosher Supervision',
      image: ReserveImages.kosherSupervision,
    ),
  ];

  static List<ImageTile> get _reserveExplore => [
    ImageTile(
      label: 'Attractions',
      image: ReserveImages.exploreAttractions,
    ),
  ];

  /// Gold er "Programs" section (Figma order, Spa shoho)
  static List<ImageTile> get _goldPrograms => [
    ImageTile(
      label: 'Entertainment',
      image: ImagesLink.diamond_entertainment,
    ),
    ImageTile(label: 'Kids Program', image: _pool[4]),
    ImageTile(label: 'Spa', image: ImagesLink.spa),
    ImageTile(label: 'Kosher Supervision', image: _pool[7]),
    ImageTile(label: 'Chefs', image: _pool[6]),
    ImageTile(label: 'Scholars', image: _pool[5]),
  ];

  /// Blue er "Program" section (web: Entertainment, Kids Program, Scholars)
  static List<ImageTile> get _blueTiles => [
    ImageTile(
      label: 'Entertainment',
      image: CasaNizucImages.programEntertainment,
    ),
    ImageTile(label: 'Kids Program', image: CasaNizucImages.programKids),
    ImageTile(label: 'Scholars', image: CasaNizucImages.programScholars),
  ];

  static List<ImageTile> get _explore => [
    ImageTile(label: 'Attractions', image: _pool[8]),
  ];

  /// Blue er "Local Attractions" section (web: Local Attractions, Beach Club, La Aldea)
  static List<ImageTile> get _blueExplore => [
    ImageTile(
      label: 'Attractions',
      image: CasaNizucImages.exploreAttractions,
    ),
    ImageTile(label: 'Beach Club', image: CasaNizucImages.beachClub),
    ImageTile(label: 'La Aldea', image: CasaNizucImages.laAldea),
  ];

  static EventDetailModel forProgram(ProgramModel? program) {
    final title = (program?.title ?? '').toLowerCase();

    if (title.contains('guettaway')) return _gold(program!);
    if (title.contains('blue')) return _blue(program!);
    return _reserve(program);
  }

  // ---------------- Diamond Club Reserve ----------------
  static EventDetailModel _reserve(ProgramModel? program) {
    return EventDetailModel(
      title: program?.title ?? 'Diamond Club Reserve',
      subtitle: ReserveData.subtitle,
      heroImage: ReserveImages.eventHero,
      partners: const ['ST.REGIS', 'PASSOVER 2027', 'EDITION'],
      highlights: const [
        'The highest level of luxury accommodations',
        'Exclusive service & personalized attention',
        'Premium dining & signature experience',
        'Limited availability',
      ],
      about: ReserveData.about,
      stays: [
        ResortModel(
          name: 'The St. Regis Kanai Resort',
          heroImage: ReserveImages.stayStRegis, // stay card er image
          detailHeroImage: ReserveImages.stRegisHero, // resort details hero
          sections: _tiles(
            _reserveTiles,
            0,
            images: _stRegisTileImages,
          ),
          rooms: ReserveRoomsData.stRegisRooms,
          dining: ReserveDiningData.stRegisDining,
          pools: ReservePoolsData.stRegisPools,
          wellness: ReserveWellnessData.stRegisWellness,
          spa: ReserveWellnessData.stRegisSpa,
        ),
        ResortModel(
          name: 'The Riviera Maya EDITION at Kanai',
          heroImage: ReserveImages.stayEdition, // stay card er image
          detailHeroImage: ReserveImages.editionHero, // resort details hero
          sections: _tiles(
            _editionTiles,
            4,
            images: _editionTileImages,
          ),
          rooms: ReserveRoomsData.editionRooms,
          dining: ReserveDiningData.editionDining,
          pools: ReservePoolsData.editionPools,
          wellness: ReserveWellnessData.editionWellness,
          spa: ReserveWellnessData.editionSpa,
        ),
      ],
      experiences: _reserveExperiences,
      explore: _reserveExplore,
      scholars: ReserveData.scholars,
      entertainment: ReserveData.entertainment,
      kidsPrograms: ReserveData.kidsPrograms,
      attractions: ReserveData.attractions,
    );
  }

  // ---------------- Diamond Club Gold (Guettaway a DCV Program) ----------------
  static EventDetailModel _gold(ProgramModel program) {
    return EventDetailModel(
      title: program.title,
      subtitle: program.subtitle,
      heroImage: program.image,
      // Experiences screen er heading (Figma)
      experiencesScreenTitle: 'Diamond Club Production',
      experiencesScreenSubtitle: _screenSubtitle,
      partners: const ['PARK HYATT', 'PASSOVER 2027', 'WALDORF ASTORIA'],
      highlights: const [
        'Luxury accommodations & amenities',
        'Exceptional dining & entertainment',
        'Family-oriented programs',
        'Outstanding value',
      ],
      about: [
        'Guettaway × Diamond Club Vacations come together to create a first-of-its-kind, elevated Hamish Passover experience not simply a program, but a destination. Set across two spectacular five-diamond resorts, Waldorf Astoria Riviera Maya and Park Hyatt Riviera Maya, this extraordinary beachfront sanctuary spans hundreds of acres of pristine coastline and lush tropical jungle.',
        'Guests will enjoy world-class accommodations, exceptional dining, pristine beaches, outstanding amenities and service, thoughtfully curated entertainment, and dedicated separate swimming options  all designed to deliver an uncompromising luxury Passover experience unlike anything before it, When two of the world’s leading luxury hotel brands and two of the most experienced names in kosher hospitality come together, it’s more than a program. It’s an experience.',
      ],
      stays: [
        ResortModel(
          name: 'Waldorf Astoria Riviera Maya',
          heroImage: ImagesLink.waldorf_astoria, // stay card er image
          detailHeroImage: ImagesLink.waldorf_top_image, // resort details hero
          sections: _tiles(
            _goldTiles,
            0,
            images: _waldorfTileImages,
            fallback: ImagesLink.waldorf_astoria,
          ),
          rooms: WaldorfData.rooms,
          dining: WaldorfData.dining,
          pools: WaldorfData.pools,
          wellness: WaldorfData.wellness,
        ),
        ResortModel(
          name: 'Park Hyatt Riviera Maya',
          heroImage: ImagesLink.park_hyatt, // stay card er image
          detailHeroImage: ImagesLink.park_top_image, // resort details hero
          sections: _tiles(
            _editionTiles,
            0,
            images: _parkHyattTileImages,
            fallback: ImagesLink.park_hyatt,
          ),
          rooms: ParkHyattData.rooms,
          dining: ParkHyattData.dining,
          pools: ParkHyattData.pools,
          wellness: ParkHyattData.wellness,
          spa: ParkHyattData.spa,
        ),
      ],
      stayAspectRatio: _wideStayRatio,
      experiencesTitle: 'Programs',
      experiences: _goldPrograms,
      explore: _explore,
      scholars: WaldorfData.scholars,
    );
  }

  // ---------------- Diamond Club Blue (Diamond Blue by DCV) ----------------
  static EventDetailModel _blue(ProgramModel program) {
    return EventDetailModel(
      title: program.title,
      subtitle: program.subtitle,
      heroImage: program.image,
      // Experiences screen er heading (Figma)
      experiencesScreenTitle: 'Diamond Club Blue',
      experiencesScreenSubtitle: _screenSubtitle,
      partners: const ['CASA NIZUC', 'MARRIOTT BONVOY'],
      highlights: const [
        'Full Diamond Club Passover experience',
        'Beautiful resort & excellent dining',
        'Family-friendly atmosphere',
        'Most accessible price point',
      ],
      about: [
        'Diamond Blue by DCV was created to make an exceptional Passover experience more accessible. Enjoy the hospitality, outstanding cuisine, attentive service and thoughtful programming you expect from Diamond Club Vacations — all at an exceptional value.',
        'Set at the brand-new Casa Nizuc Resort, Diamond Blue brings together great food, entertainment and warm hospitality for a memorable Passover in the Riviera Maya.',
      ],
      stays: [
        ResortModel(
          name: 'Casa Nizuc',
          // stay card ar resort details hero: web er Casa Nizuc hero image
          heroImage: CasaNizucImages.hero,
          detailHeroImage: CasaNizucImages.hero,
          sections: _tiles(
            _goldTiles,
            0,
            images: _nizucTileImages,
            fallback: CasaNizucImages.hero,
          ),
          rooms: RoomData.nizucRooms,
          dining: ResortAmenities.nizucDining,
          pools: ResortAmenities.nizucPools,
          wellness: ResortAmenities.nizucWellness,
        ),
      ],
      stayAspectRatio: _wideStayRatio,
      experiencesTitle: 'Programs',
      experiences: _blueTiles,
      explore: _blueExplore,
      scholars: PeoplePlacesData.nizucScholars,
      entertainment: CasaNizucData.entertainment,
      kidsPrograms: CasaNizucData.kidsPrograms,
      attractions: CasaNizucData.attractions,
    );
  }
}