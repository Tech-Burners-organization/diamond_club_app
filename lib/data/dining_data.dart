import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/dining_models.dart';

class DiningData {
  DiningData._();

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

  static List<String> _images(int shift) =>
      List.generate(7, (i) => _pool[(i + shift) % _pool.length]);

  static const List<ScheduleRow> _schedule = [
    ScheduleRow(days: 'Mon, Wed, Fri-Sun', hours: '5:30 PM-11:00 PM'),
    ScheduleRow(days: 'Tue, Thu', hours: 'Closed', closed: true),
  ];

  static const String _placeholderAbout = 'Description coming soon.';

  // TODO: API theke ashbe
  static List<RestaurantModel> get restaurants => [
    RestaurantModel(
      name: "KI'IS Fine Fusion",
      cuisine: 'Other',
      about: _placeholderAbout,
      images: _images(0),
      schedule: _schedule,
      dressCode: 'Casual',
    ),
    RestaurantModel(
      name: "SO'OL - Steak House",
      cuisine: 'Seafood',
      about: _placeholderAbout,
      images: _images(1),
      schedule: _schedule,
      dressCode: 'Casual',
    ),
    RestaurantModel(
      name: 'Pool Bar',
      cuisine: 'Mediterranean',
      about: _placeholderAbout,
      images: _images(2),
      schedule: _schedule,
      dressCode: 'Casual',
    ),
    RestaurantModel(
      name: 'Lobby Bar',
      cuisine: 'Multiple cuisines',
      about: _placeholderAbout,
      images: _images(3),
      schedule: _schedule,
      dressCode: 'Casual',
    ),
    RestaurantModel(
      name: 'Toro',
      cuisine: 'Latin American',
      about:
      'Dine amidst an eclectic, well-appointed residential environment at Toro restaurant. This bespoke dining venue invites guests to sample dishes reflecting the spirit of Mexico and Latin America under the direction of Chef Richard Sandoval.',
      images: _images(4),
      schedule: _schedule,
      dressCode: 'Casual',
    ),
  ];
}