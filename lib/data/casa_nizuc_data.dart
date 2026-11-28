import 'package:diamond_club/config/casa_nizuc_images.dart';
import 'package:diamond_club/data/experience_data.dart';
import 'package:diamond_club/data/models/experience_models.dart';
import 'package:diamond_club/data/models/people_places_models.dart';

/// Casa Nizuc (Diamond Blue) er Entertainment, Kids Program ar Attractions.
/// Web: dcvacations.com/offerings/passover-collection-2027/programs/blue/...
class CasaNizucData {
  CasaNizucData._();

  // ---------------------------------------------------------------- Entertainment
  // TODO: After Party ar Fire Shows er detail text web er modal theke milay nite hobe
  // (ekhon age er Figma text). Web card e Fire Shows e kono description nai.
  static List<EntertainmentItem> get entertainment => [
    EntertainmentItem(
      title: 'Something Big Is Coming',
      summary: 'Coming soon',
      detail: 'Coming soon',
      image: CasaNizucImages.programEntertainment,
    ),
    EntertainmentItem(
      title: 'The After Party',
      summary: 'The party never stops',
      detail:
      'When the main event ends, the night is just beginning. DJ parties, hookah, disco, casino nights, and more await.',
      image: CasaNizucImages.entertainmentNightlife,
    ),
    EntertainmentItem(
      title: 'Fire Shows',
      summary: '',
      detail:
      'Feel the energy of the Riviera Maya with breathtaking fire performances.',
      image: CasaNizucImages.entertainmentFire,
    ),
    EntertainmentItem(
      title: 'DJ Pinny & Yiddi',
      summary:
      'DJ Pinny and DJ Yiddi are set to ignite the party and keep the celebration going all night long, with an unforgettable mix of music and energy.',
      detail:
      'DJ Pinny and DJ Yiddi are set to ignite the party and keep the celebration going all night long, with an unforgettable mix of music and energy.',
      image: CasaNizucImages.entertainmentDj,
    ),
  ];

  // ---------------------------------------------------------------- Kids Program
  // Day Camp er text Reserve er Day Camp theke nea (web modal er text screenshot pele milay nibo).
  static List<KidsProgramItem> get kidsPrograms {
    final dayCamp = ExperienceData.kidsPrograms.first;

    return [
      KidsProgramItem(
        title: dayCamp.title,
        summary: dayCamp.summary,
        detailTitle: dayCamp.detailTitle,
        detailSummary: dayCamp.detailSummary,
        images: [CasaNizucImages.programKids],
        bodyTitle: dayCamp.bodyTitle,
        body: dayCamp.body,
      ),
      KidsProgramItem(
        title: 'Babysitting',
        summary:
        'A free, responsible babysitting service will be available during camp hours in our special Toddler’s Camp. Private babysitting is available for a fee.',
        detailTitle: 'Babysitting',
        detailSummary:
        'A free, responsible babysitting service will be available during camp hours in our special Toddler’s Camp. Private babysitting is available for a fee.',
        images: [CasaNizucImages.kidsBabysitting],
      ),
    ];
  }

  // ---------------------------------------------------------------- Local Attractions
  static List<AttractionItem> get attractions => [
    AttractionItem(
      title: 'Cancun Underwater Museum',
      summary:
      'Dive into an underwater art gallery with over 500 sculptures, promoting coral reef conservation.',
      detail:
      'Dive into an underwater art gallery with over 500 sculptures, promoting coral reef conservation.',
      image: CasaNizucImages.attractionUnderwaterMuseum,
      mapQuery: 'Cancun Underwater Museum',
    ),
    AttractionItem(
      title: 'Chichen Itza',
      summary:
      'Step back in time at this iconic Mayan archaeological site, home to the legendary El Castillo pyramid.',
      detail:
      'Step back in time at this iconic Mayan archaeological site, home to the legendary El Castillo pyramid.',
      image: CasaNizucImages.attractionChichenItza,
      mapQuery: 'Chichen Itza',
    ),
    AttractionItem(
      title: 'Xplor Park',
      summary:
      'An exhilarating adventure park with zip-lines, underground rivers, and amphibious vehicles for thrill-seekers.',
      detail:
      'An exhilarating adventure park with zip-lines, underground rivers, and amphibious vehicles for thrill-seekers.',
      image: CasaNizucImages.attractionXplor,
      mapQuery: 'Xplor Park',
    ),
    AttractionItem(
      title: 'Xcaret Park',
      summary:
      'A spectacular eco-archaeological park that celebrates the culture and nature of Mexico.',
      detail:
      'A spectacular eco-archaeological park that celebrates the culture and nature of Mexico.',
      image: CasaNizucImages.attractionXcaret,
      mapQuery: 'Xcaret Park',
    ),
    AttractionItem(
      title: 'San Miguelito Ruins',
      summary:
      'Discover a small Mayan site in the Cancun Hotel Zone, set between the lagoon and the sea, next to the Mayan Museum.',
      detail:
      'Discover a small Mayan site in the Cancun Hotel Zone, set between the lagoon and the sea, next to the Mayan Museum.',
      image: CasaNizucImages.attractionSanMiguelito,
      mapQuery: 'San Miguelito Ruins Cancun',
    ),
    AttractionItem(
      title: 'Playa Delfines',
      summary:
      'Relax on one of Cancun\'s most beautiful public beaches: wide white sand, turquoise water and sweeping views of the Caribbean.',
      detail:
      'Relax on one of Cancun\'s most beautiful public beaches: wide white sand, turquoise water and sweeping views of the Caribbean.',
      image: CasaNizucImages.attractionPlayaDelfines,
      mapQuery: 'Playa Delfines Cancun',
    ),
    AttractionItem(
      title: 'La Isla Shopping Village',
      summary:
      'Stroll this open-air lagoonside shopping village in the Hotel Zone, with boutiques, restaurants and a panoramic ferris wheel.',
      detail:
      'Stroll this open-air lagoonside shopping village in the Hotel Zone, with boutiques, restaurants and a panoramic ferris wheel.',
      image: CasaNizucImages.attractionLaIsla,
      mapQuery: 'La Isla Shopping Village Cancun',
    ),
    AttractionItem(
      title: 'Mayan Museum of Cancun',
      summary:
      'See ancient Mayan artifacts and sculpture at the Mayan Museum, then walk through the archaeological site next door.',
      detail:
      'See ancient Mayan artifacts and sculpture at the Mayan Museum, then walk through the archaeological site next door.',
      image: CasaNizucImages.attractionMayanMuseum,
      mapQuery: 'Mayan Museum of Cancun',
    ),
    AttractionItem(
      title: 'Torre Escenica',
      summary:
      'Ride the rotating observation tower for panoramic views of the Nichupte lagoon, the Hotel Zone and the Caribbean Sea.',
      detail:
      'Ride the rotating observation tower for panoramic views of the Nichupte lagoon, the Hotel Zone and the Caribbean Sea.',
      image: CasaNizucImages.attractionTorreEscenica,
      mapQuery: 'Torre Escenica Cancun',
    ),
  ];
}