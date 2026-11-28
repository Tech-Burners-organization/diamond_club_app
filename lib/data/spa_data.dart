import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/data/models/dining_models.dart';

class SpaData {
  SpaData._();

  static const String _about =
      'The spa offers hydrotherapy pools, a Turkish hammam, steam and chromotherapy treatment, massages, facials, a wellness deck, beauty salon, and a fitness center.';

  // The St. Regis Kanai Resort er Spa
  // TODO: API theke ashbe
  static PoolModel get kanaiSpa => PoolModel(
    name: 'Spa',
    location: 'Beach',
    locationDetail: 'Beach',
    about: _about,
    images: const [
      ImagesLink.spa_1,
      ImagesLink.spa_2,
      ImagesLink.spa_3,
      ImagesLink.spa_4,
    ],
    schedule: const [
      ScheduleRow(days: 'Mon-Sun', hours: '8:00 AM-11:00 PM'),
    ],
  );

  // Default (Edition ba jekhane resort-er alada Spa data nei): placeholder
  static const List<String> _pool = [
    ImagesLink.servicePassover,
    ImagesLink.serviceCasaNizuc,
    ImagesLink.serviceWeddings,
    ImagesLink.servicePrivate,
    ImagesLink.programReserve,
    ImagesLink.programGuettaway,
  ];

  static PoolModel get spa => PoolModel(
    name: 'Spa',
    location: 'Beach',
    locationDetail: 'Beach',
    about: _about,
    images: _pool,
    schedule: const [
      ScheduleRow(days: 'Mon-Sun', hours: '8:00 AM-11:00 PM'),
    ],
  );
}