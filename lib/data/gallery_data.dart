import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/amenity_data.dart';
import 'package:diamond_club/data/dining_data.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/data/models/dining_models.dart';
import 'package:diamond_club/data/models/event_detail_models.dart';
import 'package:diamond_club/data/models/gallery_models.dart';
import 'package:diamond_club/data/models/room_models.dart';
import 'package:diamond_club/data/room_data.dart';

/// Resort Gallery er sections. Resort-er nijer data theke toiri hoy.
class GalleryData {
  GalleryData._();

  /// Duplicate image bad diye, order thik rekhe
  static List<String> _unique(Iterable<String> images, {int? max}) {
    final list = images.toSet().toList();
    return max == null ? list : list.take(max).toList();
  }

  /// Resort er nijer image diye gallery (resort onujayi alada)
  static List<GallerySection> fromResort(ResortModel resort) {
    return _build(
      // Resort View: resort er hero + tile image gulo
      overview: _unique([
        resort.detailImage,
        resort.heroImage,
        ...resort.sections.map((s) => s.image),
      ], max: 9),
      // resort-er data na thakle default placeholder
      rooms: resort.rooms ?? RoomData.defaultRooms,
      restaurants: resort.dining ?? DiningData.restaurants,
      pools: resort.pools ?? AmenityData.pools,
    );
  }

  /// Argument chhara khulle (fallback)
  static List<GallerySection> get defaults => _build(
    overview: const [
      ImagesLink.exploreHero,
      ImagesLink.eventsHero,
      ImagesLink.servicePassover,
      ImagesLink.serviceCasaNizuc,
      ImagesLink.serviceWeddings,
    ],
    rooms: RoomData.defaultRooms,
    restaurants: DiningData.restaurants,
    pools: AmenityData.pools,
  );

  static List<GallerySection> _build({
    required List<String> overview,
    required List<RoomModel> rooms,
    required List<RestaurantModel> restaurants,
    required List<PoolModel> pools,
  }) {
    // Rooms: prothome prottek room er thumbnail, tarpor prothom room er baki photo
    final roomImages = _unique([
      ...rooms.map((r) => r.thumbnail),
      if (rooms.isNotEmpty) ...rooms.first.images.map((i) => i.image),
    ], max: 5);

    final poolImages = _unique(pools.expand((p) => p.images), max: 6);
    final diningImages = _unique(restaurants.map((r) => r.thumbnail), max: 6);

    final sections = <GallerySection>[
      GallerySection(tab: 'Resort View', title: 'Overview', images: overview),
      GallerySection(
        tab: 'Rooms & Suits',
        title: 'Rooms & Suits',
        images: roomImages,
      ),
      GallerySection(
        tab: 'Pools & Beach',
        title: 'Pools & Beach',
        images: poolImages,
      ),
      GallerySection(tab: 'Dining', title: 'Dining', images: diningImages),
    ];

    // Khali section dekhabo na
    return sections.where((s) => s.images.isNotEmpty).toList();
  }
}