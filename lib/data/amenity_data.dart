import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/data/models/dining_models.dart';

class AmenityData {
  AmenityData._();

  static const List<String> _pool = [
    ImagesLink.programReserve,
    ImagesLink.servicePassover,
    ImagesLink.serviceCasaNizuc,
    ImagesLink.serviceWeddings,
    ImagesLink.servicePrivate,
    ImagesLink.programGuettaway,
    ImagesLink.programDiamondBlue,
    ImagesLink.exploreHero,
    ImagesLink.eventsHero,
  ];

  static List<String> _images(int shift, {int count = 4}) =>
      List.generate(count, (i) => _pool[(i + shift) % _pool.length]);

  // ---------------- Pools ----------------
  static const String _poolAbout =
      'Each pool is designed to create a luxurious and serene atmosphere. Relax in the hammocks and bask in the warm sun while savoring delicious food or a specialty cocktail.';

  static const List<ScheduleRow> _poolSchedule = [
    ScheduleRow(days: 'Mon, Wed, Fri-Sun', hours: '5:30 PM-11:00 PM'),
  ];

  // TODO: API theke ashbe
  static List<PoolModel> get pools => [
    PoolModel(
      name: 'Cabanas',
      location: 'Beach',
      locationDetail: 'Beach',
      about: _poolAbout,
      images: _images(0),
      schedule: _poolSchedule,
    ),
    PoolModel(
      name: 'Family Pool',
      location: 'Outdoor, On Property',
      locationDetail: 'Beach',
      about: _poolAbout,
      images: _images(1),
      schedule: _poolSchedule,
    ),
    PoolModel(
      name: 'Serenity Pool',
      location: 'Outdoor, On Property',
      locationDetail: 'Outdoor, On Property',
      about: _poolAbout,
      images: _images(2),
      schedule: _poolSchedule,
    ),
    PoolModel(
      name: 'Main Pool',
      location: 'Outdoor, On Property',
      locationDetail: 'Outdoor, On Property',
      about: _poolAbout,
      images: _images(3),
      schedule: _poolSchedule,
    ),
    PoolModel(
      name: 'Whirlpool',
      location: 'At the Family Pool Area',
      locationDetail: 'At the Family Pool Area',
      about: _poolAbout,
      images: _images(4),
      schedule: _poolSchedule,
    ),
  ];

  // ---------------- Wellness & Fitness ----------------
  static const String _classDesc =
      'Yoga classes, meditation, wellness workshops, and fitness classes.';

  static const String _spaAbout =
      'The spa offers hydrotherapy pools, a Turkish hammam, steam and chromotherapy treatment, massages, facials, a wellness deck, beauty salon, and a fitness center.';

  static WellnessItem _item({
    required String title,
    required String description,
    required int shift,
    String? about,
    String location = 'Indoor',
  }) {
    final images = _images(shift, count: 3);

    return WellnessItem(
      title: title,
      description: description,
      image: images.first,
      detail: PoolModel(
        name: title,
        location: location,
        locationDetail: location,
        about: about ?? description,
        images: images,
        schedule: const [
          ScheduleRow(days: 'Mon-Sun', hours: '09:00 AM-07:00 PM'),
        ],
      ),
    );
  }

  // TODO: API theke ashbe (description gulo placeholder)
  static List<WellnessSection> get wellnessSections => [
    WellnessSection(
      title: 'The Spa',
      items: [
        _item(
          title: 'Spa',
          description: _spaAbout,
          shift: 0,
        ),
        _item(
          title: 'Beauty Salon',
          description:
          'Detoxify, relax, and rejuvenate as the soothing steam restores your skin and spirit.',
          shift: 1,
        ),
        _item(
          title: 'Body Treatments',
          description:
          'Our body rituals offer a journey of renewal through time-honored techniques and natural ingredients.',
          about: _spaAbout,
          shift: 2,
        ),
      ],
    ),
    WellnessSection(
      title: 'Wellness Deck',
      items: [
        _item(
          title: 'Salt & Soul Yoga',
          description: _classDesc,
          shift: 3,
          location: 'Beach',
        ),
        _item(
          title: 'Rola Spin Classes',
          description: _classDesc,
          shift: 4,
          location: 'Beach',
        ),
        _item(
          title: 'Hit - Pilates - Zumba',
          description: _classDesc,
          shift: 5,
          location: 'Beach',
        ),
        _item(
          title: 'Latin Dance Classes',
          description: _classDesc,
          shift: 6,
          location: 'Beach',
        ),
        _item(
          title: 'Aqua Zumba',
          description: _classDesc,
          shift: 7,
          location: 'Pool',
        ),
        _item(
          title: 'Rituals',
          description:
          'Drawn from ancient traditions, our spa rituals are designed to restore balance and calm.',
          shift: 8,
        ),
        _item(
          title: 'Meditation',
          description: _classDesc,
          shift: 0,
          location: 'Beach',
        ),
      ],
    ),
    WellnessSection(
      title: 'Fitness Center',
      items: [
        _item(
          title: 'Athletic Club',
          description:
          'Stay active with our daily fitness classes, ranging from exercise classes to guided workouts.',
          shift: 1,
        ),
      ],
    ),
  ];
}