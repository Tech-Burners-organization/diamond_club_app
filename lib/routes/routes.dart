import 'package:diamond_club/feature/dining/dining_bindings.dart';
import 'package:diamond_club/feature/dining/dining_screen.dart';
import 'package:diamond_club/feature/dining/restaurant_details_screen.dart';
import 'package:diamond_club/feature/dining/restaurant_gallery_screen.dart';
import 'package:diamond_club/feature/event_details/event_details_binding.dart';
import 'package:diamond_club/feature/event_details/event_details_screen.dart';
import 'package:diamond_club/feature/event_details/event_experiences_screen.dart';
import 'package:diamond_club/feature/event_details/resort_details_binding.dart';
import 'package:diamond_club/feature/event_details/resort_details_screen.dart';
import 'package:diamond_club/feature/inquiry/inquiry_binding.dart';
import 'package:diamond_club/feature/inquiry/inquiry_screen.dart';
import 'package:diamond_club/feature/navigation/navigation_binding.dart';
import 'package:diamond_club/feature/navigation/navigation_screen.dart';
import 'package:diamond_club/feature/pools/pool_details_screen.dart';
import 'package:diamond_club/feature/pools/pools_bindings.dart';
import 'package:diamond_club/feature/pools/pools_screen.dart';
import 'package:diamond_club/feature/rooms/room_details_screen.dart';
import 'package:diamond_club/feature/rooms/room_gallery_screen.dart';
import 'package:diamond_club/feature/rooms/room_preview_screen.dart';
import 'package:diamond_club/feature/rooms/rooms_bindings.dart';
import 'package:diamond_club/feature/rooms/rooms_suits_screen.dart';
import 'package:diamond_club/feature/splash_screen/splash_screen.dart';
import 'package:diamond_club/feature/wellness/wellness_binding.dart';
import 'package:diamond_club/feature/wellness/wellness_screen.dart';
import 'package:diamond_club/feature/gallery/gallery_bindings.dart';
import 'package:diamond_club/feature/gallery/gallery_preview_screen.dart';
import 'package:diamond_club/feature/gallery/resort_gallery_screen.dart';
import 'package:diamond_club/feature/spa/spa_binding.dart';
import 'package:diamond_club/feature/spa/spa_screen.dart';
import 'package:diamond_club/feature/entertainment/entertainment_bindings.dart';
import 'package:diamond_club/feature/entertainment/entertainment_details_screen.dart';
import 'package:diamond_club/feature/entertainment/entertainment_screen.dart';
import 'package:diamond_club/feature/kids_program/kids_bindings.dart';
import 'package:diamond_club/feature/kids_program/kids_details_screen.dart';
import 'package:diamond_club/feature/kids_program/kids_program_screen.dart';
import 'package:diamond_club/feature/attractions/attraction_details_screen.dart';
import 'package:diamond_club/feature/attractions/attractions_bindings.dart';
import 'package:diamond_club/feature/attractions/attractions_screen.dart';
import 'package:diamond_club/feature/scholars/scholar_details_screen.dart';
import 'package:diamond_club/feature/scholars/scholars_bindings.dart';
import 'package:diamond_club/feature/scholars/scholars_screen.dart';
import 'package:get/get.dart';


final List<GetPage> routes =[
  GetPage( name: AppRoutes.SPLASHSCREEN, page: ()=>  const SplashScreen()),
  GetPage(name: AppRoutes.NAVIGATIONBAR, page: () => const NavigationScreen(), binding: NavigationBinding(),),
  GetPage(name: AppRoutes.INQUIRYSCREEN, page: () => const InquiryScreen(), binding: InquiryBinding(),),
  GetPage(name: AppRoutes.EVENTDETAILS, page: () => const EventDetailsScreen(), binding: EventDetailsBinding(),),
  GetPage(name: AppRoutes.EVENTEXPERIENCES, page: () => const EventExperiencesScreen(),),
  GetPage(name: AppRoutes.RESORTDETAILS, page: () => const ResortDetailsScreen(), binding: ResortDetailsBinding(),),
  GetPage(name: AppRoutes.ROOMSSUITS, page: () => const RoomsSuitsScreen(), binding: RoomsBinding(),),
  GetPage(name: AppRoutes.ROOMDETAILS, page: () => const RoomDetailsScreen(), binding: RoomDetailsBinding(),),
  GetPage(name: AppRoutes.ROOMGALLERY, page: () => const RoomGalleryScreen(), binding: RoomGalleryBinding(),),
  GetPage(name: AppRoutes.ROOMPREVIEW, page: () => const RoomPreviewScreen(), binding: RoomPreviewBinding(),),
  GetPage(name: AppRoutes.DINING, page: () => const DiningScreen(), binding: DiningBinding(),),
  GetPage(name: AppRoutes.RESTAURANTDETAILS, page: () => const RestaurantDetailsScreen(), binding: RestaurantDetailsBinding(),),
  GetPage(name: AppRoutes.RESTAURANTGALLERY, page: () => const RestaurantGalleryScreen(), binding: RestaurantGalleryBinding(),),
  GetPage(name: AppRoutes.POOLS, page: () => const PoolsScreen(), binding: PoolsBinding(),),
  GetPage(name: AppRoutes.POOLDETAILS, page: () => const PoolDetailsScreen(), binding: PoolDetailsBinding(),),
  GetPage(name: AppRoutes.WELLNESS, page: () => const WellnessScreen(), binding: WellnessBinding(),),
  GetPage(name: AppRoutes.SPA, page: () => const SpaScreen(), binding: SpaBinding(),),
  GetPage(name: AppRoutes.RESORTGALLERY, page: () => const ResortGalleryScreen(), binding: ResortGalleryBinding(),),
  GetPage(name: AppRoutes.GALLERYPREVIEW, page: () => const GalleryPreviewScreen(), binding: GalleryPreviewBinding(),),
  GetPage(name: AppRoutes.ENTERTAINMENT, page: () => const EntertainmentScreen(), binding: EntertainmentBinding(),),
  GetPage(name: AppRoutes.ENTERTAINMENTDETAILS, page: () => const EntertainmentDetailsScreen(), binding: EntertainmentDetailsBinding(),),
  GetPage(name: AppRoutes.KIDSPROGRAM, page: () => const KidsProgramScreen(), binding: KidsProgramBinding(),),
  GetPage(name: AppRoutes.KIDSDETAILS, page: () => const KidsDetailsScreen(), binding: KidsDetailsBinding(),),
  GetPage(name: AppRoutes.SCHOLARS, page: () => const ScholarsScreen(), binding: ScholarsBinding(),),
  GetPage(name: AppRoutes.SCHOLARDETAILS, page: () => const ScholarDetailsScreen(), binding: ScholarDetailsBinding(),),
  GetPage(name: AppRoutes.ATTRACTIONS, page: () => const AttractionsScreen(), binding: AttractionsBinding(),),
  GetPage(name: AppRoutes.ATTRACTIONDETAILS, page: () => const AttractionDetailsScreen(), binding: AttractionDetailsBinding(),),
];

class AppRoutes {
  AppRoutes._();
  static const String SPLASHSCREEN = "/";
  static const String NAVIGATIONBAR = '/navigation';
  static const String INQUIRYSCREEN = '/inquiry';
  static const String EVENTDETAILS = '/event-details';
  static const String EVENTEXPERIENCES = '/event-experiences';
  static const String RESORTDETAILS = '/resort-details';
  static const String ROOMSSUITS = '/rooms-suits';
  static const String ROOMDETAILS = '/room-details';
  static const String ROOMGALLERY = '/room-gallery';
  static const String ROOMPREVIEW = '/room-preview';
  static const String DINING = '/dining';
  static const String RESTAURANTDETAILS = '/restaurant-details';
  static const String RESTAURANTGALLERY = '/restaurant-gallery';
  static const String POOLS = '/pools';
  static const String POOLDETAILS = '/pool-details';
  static const String WELLNESS = '/wellness';
  static const String SPA = '/spa';
  static const String RESORTGALLERY = '/resort-gallery';
  static const String GALLERYPREVIEW = '/gallery-preview';
  static const String ENTERTAINMENT = '/entertainment';
  static const String ENTERTAINMENTDETAILS = '/entertainment-details';
  static const String KIDSPROGRAM = '/kids-program';
  static const String KIDSDETAILS = '/kids-details';
  static const String SCHOLARS = '/scholars';
  static const String SCHOLARDETAILS = '/scholar-details';
  static const String ATTRACTIONS = '/attractions';
  static const String ATTRACTIONDETAILS = '/attraction-details';
}