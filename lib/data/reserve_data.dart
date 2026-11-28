import 'package:diamond_club/config/reserve_images.dart';
import 'package:diamond_club/data/models/experience_models.dart';
import 'package:diamond_club/data/models/people_places_models.dart';

/// Diamond Club Reserve er data (web: dcvacations.com/.../programs/diamond-club-reserve).
/// Casa Nizuc ar Guettaway er data ekhane nai.
class ReserveData {
  ReserveData._();

  // ---------------------------------------------------------------- Event page
  static const String subtitle =
      'The Riviera Maya, Kanai · our most exclusive Passover experience';

  static const List<String> about = [
    'A Boutique Passover Experience',
    'The St. Regis & EDITION Resorts at Kanai | Riviera Maya',
    'Welcome to Diamond Club Reserve',
    'This Passover, Diamond Club Vacations invites you to experience something truly extraordinary at two of the Riviera Maya’s most spectacular beachfront resorts — The St. Regis and The Riviera Maya EDITION at Kanai.',
    'Combining world-class hospitality with the signature warmth and personal attention that define Diamond Club, our boutique Passover experience brings together exceptional cuisine, inspiring programming, outstanding entertainment, and unforgettable family moments in a setting unlike any other.',
    'Discover Kanai — A Destination Like No Other',
    'Nestled along the pristine Caribbean coastline, Kanai is an exclusive 680-acre development surrounded by protected natural beauty. Home to The St. Regis and EDITION resorts, this remarkable destination offers breathtaking architecture, lush tropical landscapes, and nearly two miles of white-sand beaches.',
    'Conveniently located approximately 30 minutes from Cancun International Airport and just minutes from Playa del Carmen, Kanai provides the perfect balance of privacy, sophistication, and accessibility.',
    'Two Iconic Resorts. One Extraordinary Experience.',
    'Discover the distinctive elegance of The St. Regis and the contemporary sophistication of The Riviera Maya EDITION.',
    'From spectacular beachfront pools and beautifully designed accommodations to world-class spas, wellness facilities, private cabanas, and inviting outdoor spaces, every detail creates an atmosphere of relaxation and indulgence.',
    'Whether enjoying a peaceful morning by the Caribbean Sea, exploring the natural beauty of the Riviera Maya, or spending quality time with family and friends, every day offers something special.',
    'The Diamond Club Experience',
    'At Diamond Club, we believe that an exceptional Passover experience is about much more than a beautiful destination.',
    'Our dedicated culinary team presents an outstanding selection of gourmet dining experiences, complemented by carefully curated wines, premium beverages, and attentive service.',
    'Throughout your stay, enjoy inspiring speakers, spectacular live entertainment, thoughtfully planned activities, and a vibrant holiday atmosphere.',
    'For our younger guests, our professionally organized children\'s program offers engaging activities, exciting entertainment, and dedicated supervision, allowing parents to relax and enjoy their vacation.',
    'Hospitality That Feels Personal',
    'What truly sets Diamond Club apart is our commitment to making every guest feel at home.',
    'From the moment you arrive until your final farewell, our team is dedicated to delivering the personalized service, attention to detail, and welcoming atmosphere that have become the hallmarks of the Diamond Club experience.',
    'We look forward to welcoming you and your family for an unforgettable Passover 2027 at Kanai.',
    'Warmest wishes,\nJoel & The Diamond Club Team',
  ];

  // ---------------------------------------------------------------- Entertainment
  // TODO: After Party er detail text web er modal theke milay nite hobe (ekhon age er text).
  static List<EntertainmentItem> get entertainment => [
    EntertainmentItem(
      title: 'Something Is Coming',
      summary: 'Coming soon',
      detail: 'Coming soon',
      image: ReserveImages.programEntertainment,
    ),
    EntertainmentItem(
      title: 'Renowned Comedian Elon Gold',
      summary:
      'From his Orthodox upbringing to being an NYU dropout, comedian Elon Gold brings his renowned stand-up.',
      detail:
      'From his Orthodox upbringing to being an NYU dropout, comedian Elon Gold brings his renowned stand-up.',
      image: ReserveImages.entertainmentElonGold,
    ),
    EntertainmentItem(
      title: 'Something Big Is Coming',
      summary: 'Coming soon',
      detail: 'Coming soon',
      image: ReserveImages.programEntertainment,
    ),
    EntertainmentItem(
      title: 'The After Party',
      summary:
      'As night falls, SO’OL beach club comes alive with vibrant DJ parties, hookah, disco and casino nights.',
      detail:
      'When the main event ends, the night is just beginning. DJ parties, hookah, disco, casino nights, and more await.',
      image: ReserveImages.entertainmentNightlife,
    ),
    EntertainmentItem(
      title: 'Fire Shows',
      summary:
      'Feel the energy of the Riviera Maya with breathtaking fire performances.',
      detail:
      'Feel the energy of the Riviera Maya with breathtaking fire performances.',
      image: ReserveImages.entertainmentFire,
    ),
    EntertainmentItem(
      title: 'DJ Pinny & Yiddi',
      summary:
      'DJ Pinny and DJ Yiddi are set to ignite the party and keep the celebration going all night long, with an unforgettable mix of music and energy.',
      detail:
      'DJ Pinny and DJ Yiddi are set to ignite the party and keep the celebration going all night long, with an unforgettable mix of music and energy.',
      image: ReserveImages.entertainmentDj,
    ),
  ];

  // ---------------------------------------------------------------- Kids Program
  static List<KidsProgramItem> get kidsPrograms => [
    KidsProgramItem(
      title: 'Day Camp',
      summary: 'An unforgettable Passover experience for every age.',
      detailTitle: 'Day Camp',
      detailSummary:
      'We make sure every child—from our youngest guests to our teens—has an incredible Passover filled with fun, friendship, adventure, and meaningful experiences.',
      // prothom image = list er thumbnail
      images: [
        ReserveImages.dayCampCollage,
        ReserveImages.kidsBeachChessWide,
        ReserveImages.kidsWaterInflatables,
        ReserveImages.kidsBeachCornhole,
        ReserveImages.kidsBeachChessAction,
        ReserveImages.kidsBeachChessPortrait,
        ReserveImages.kidsBeachChessPlayers,
      ],
      bodyTitle: 'Day Camp Program',
      body: const [
        TextBlock(
          heading: 'Kids Day Camp',
          text:
          'Action-packed days filled with treasure hunts, arts & crafts, sports, pool activities, blowups, shows, competitions, themed activities, entertainment, and more.',
        ),
        TextBlock(
          heading: 'Teen Program',
          text:
          'Dedicated programming created specifically for teens, including sports, social events, outings, and activities designed for their age group.',
        ),
        TextBlock(
          heading: 'Chol Hamoed Trips & Adventures',
          text:
          'The excitement goes beyond the resort with special off-property trips and experiences during Chol Hamoed.',
        ),
        TextBlock(
          heading: 'Evening Entertainment',
          text:
          'Special activities, shows, competitions, and extended Chol Hamoed programming for our older children.',
        ),
        TextBlock(
          heading: 'Day Camp Director — Shlomo Meisels',
          text:
          'Overseeing our complete children’s program and ensuring an organized, exciting, and memorable experience from start to finish.',
        ),
        TextBlock(
          heading: 'Sports by Soussan Sports',
          text:
          'Professional sports programming featuring coaching, tournaments, competitions, team activities, and outdoor fun.',
        ),
        TextBlock(
          heading: 'Kiddies Program — Led by Sara',
          text:
          'A warm and nurturing environment for our youngest guests, featuring age-appropriate games, crafts, activities, and supervised play.',
        ),
        TextBlock(
          heading: 'Camp Age Groups',
          text:
          'Infants — Ages 18m–2y\nToddlers — Ages 3–5\nChildren — Ages 6–9\nPre-Teens — Ages 10–12, with extended evening programming during Chol Hamoed\nTeens — Dedicated teen activities, sports, social events, and outings',
        ),
        TextBlock(
          heading: 'Children’s Dining',
          text:
          'Delicious, kid-friendly meals are served nightly in our dedicated Children’s Dining Room.\n\nOur convenient camp and dining hours are thoughtfully coordinated with the overall entertainment and activity schedule, giving parents time to relax and enjoy the program while the kids are having an incredible experience of their own.',
        ),
        TextBlock(
          heading: 'Babysitting',
          text:
          'Babysitting is available during camp hours in our dedicated baby room.\nPrivate babysitting is also available for \$20 per hour.',
        ),
      ],
    ),
    KidsProgramItem(
      title: 'Babysitting',
      summary:
      'A free, responsible babysitting service will be available during camp hours in our special Toddler’s Camp. Private babysitting is available for a fee.',
      detailTitle: 'Babysitting',
      detailSummary:
      'A free, responsible babysitting service will be available during camp hours in our special Toddler’s Camp. Private babysitting is available for a fee.',
      images: [ReserveImages.kidsBabysitting],
    ),
  ];

  // ---------------------------------------------------------------- Scholars & Cantor
  // TODO: web er "See details" modal er bio text milay nite hobe.
  // Hajioff ar Rubanowitz er detail ager bio text, Saal ar Erickson er detail card er text.
  static List<ScholarItem> get scholars => [
    ScholarItem(
      name: 'Rabbi Lawrence Hajioff',
      summary:
      'Renowned educator, accomplished author, lecturer, and inspirational speaker whose powerful messages resonate with audiences of all backgrounds.',
      detail:
      'Rabbi Lawrence Hajioff grew up in London, England. After graduating with honors in political science from University of Manchester, he worked for MTV in news production and won a national competition to become “Jewish Stand-Up Comedian of the Year.” After deciding to pursue a career as a rabbi, Hajioff studied in Israel and then Monsey, New York, where he received his rabbinical smicha ordination.',
      image: ReserveImages.scholarHajioff,
    ),
    ScholarItem(
      name: 'Rabbi Shalom Rubanowitz',
      summary:
      'Engaging speaker and respected educator who brings a unique blend of inspiration, wisdom, and heartfelt connection to audiences of all ages.',
      detail:
      'Rabbi Shalom Rubanowitz brings a unique blend of Los Angeles and Israeli Jewish influence to his rabbinics. He spent a number of years as a child and teen studying in the holy cities of Tzefat and Jerusalem and was an active member of the Religious Zionist movement “Bnai-Akiva”.',
      image: ReserveImages.scholarRubanowitz,
    ),
    ScholarItem(
      name: 'Cantor Nissim Saal',
      summary:
      'One of the most captivating and celebrated voices in contemporary cantorial music.',
      detail:
      'One of the most captivating and celebrated voices in contemporary cantorial music.',
      image: ReserveImages.scholarSaal,
    ),
    ScholarItem(
      name: 'Cameron Erickson',
      summary: 'Founder & CEO, Potomac GR | Washington, D.C.',
      detail: 'Founder & CEO, Potomac GR | Washington, D.C.',
      image: ReserveImages.scholarErickson,
    ),
  ];

  // ---------------------------------------------------------------- Local Attractions
  static List<AttractionItem> get attractions => [
    AttractionItem(
      title: 'Cancun Underwater Museum',
      summary:
      'Dive into an underwater art gallery with over 500 sculptures, promoting coral reef conservation.',
      detail:
      'Dive into an underwater art gallery with over 500 sculptures, promoting coral reef conservation.',
      image: ReserveImages.attractionUnderwaterMuseum,
      mapQuery: 'Cancun Underwater Museum',
    ),
    AttractionItem(
      title: 'Chichen Itza',
      summary:
      'Step back in time at this iconic Mayan archaeological site, home to the legendary El Castillo pyramid.',
      detail:
      'Step back in time at this iconic Mayan archaeological site, home to the legendary El Castillo pyramid.',
      image: ReserveImages.attractionChichenItza,
      mapQuery: 'Chichen Itza',
    ),
    AttractionItem(
      title: 'Xplor Park',
      summary:
      'An exhilarating adventure park with zip-lines, underground rivers, and amphibious vehicles for thrill-seekers.',
      detail:
      'An exhilarating adventure park with zip-lines, underground rivers, and amphibious vehicles for thrill-seekers.',
      image: ReserveImages.attractionXplor,
      mapQuery: 'Xplor Park',
    ),
    AttractionItem(
      title: 'Xcaret Park',
      summary:
      'A spectacular eco-archaeological park that celebrates the culture and nature of Mexico.',
      detail:
      'A spectacular eco-archaeological park that celebrates the culture and nature of Mexico.',
      image: ReserveImages.attractionXcaret,
      mapQuery: 'Xcaret Park',
    ),
    AttractionItem(
      title: 'Coba Ruins',
      summary:
      'Explore the jungle-covered Mayan city of Coba and climb Nohoch Mul, one of the tallest pyramids on the Yucatan Peninsula.',
      detail:
      'Explore the jungle-covered Mayan city of Coba and climb Nohoch Mul, one of the tallest pyramids on the Yucatan Peninsula.',
      image: ReserveImages.attractionCoba,
      mapQuery: 'Coba Ruins',
    ),
    AttractionItem(
      title: 'Ek Balam',
      summary:
      'Visit the ancient Mayan city of Ek Balam, where you can climb the great Acropolis for views over the surrounding jungle.',
      detail:
      'Visit the ancient Mayan city of Ek Balam, where you can climb the great Acropolis for views over the surrounding jungle.',
      image: ReserveImages.attractionEkBalam,
      mapQuery: 'Ek Balam',
    ),
    AttractionItem(
      title: 'Valladolid',
      summary:
      'Stroll the colorful colonial streets of Valladolid, a charming Yucatan town with a historic convent and local markets.',
      detail:
      'Stroll the colorful colonial streets of Valladolid, a charming Yucatan town with a historic convent and local markets.',
      image: ReserveImages.attractionValladolid,
      mapQuery: 'Valladolid Yucatan',
    ),
    AttractionItem(
      title: 'San Miguelito Ruins',
      summary:
      'Discover a small Mayan site in the Cancun Hotel Zone, set between the lagoon and the sea, next to the Mayan Museum.',
      detail:
      'Discover a small Mayan site in the Cancun Hotel Zone, set between the lagoon and the sea, next to the Mayan Museum.',
      image: ReserveImages.attractionSanMiguelito,
      mapQuery: 'San Miguelito Ruins Cancun',
    ),
    AttractionItem(
      title: 'Playa Delfines',
      summary:
      'Relax on one of Cancun\'s most beautiful public beaches: wide white sand, turquoise water and sweeping views of the Caribbean.',
      detail:
      'Relax on one of Cancun\'s most beautiful public beaches: wide white sand, turquoise water and sweeping views of the Caribbean.',
      image: ReserveImages.attractionPlayaDelfines,
      mapQuery: 'Playa Delfines Cancun',
    ),
    AttractionItem(
      title: 'La Isla Shopping Village',
      summary:
      'Stroll this open-air lagoonside shopping village in the Hotel Zone, with boutiques, restaurants and a panoramic ferris wheel.',
      detail:
      'Stroll this open-air lagoonside shopping village in the Hotel Zone, with boutiques, restaurants and a panoramic ferris wheel.',
      image: ReserveImages.attractionLaIsla,
      mapQuery: 'La Isla Shopping Village Cancun',
    ),
    AttractionItem(
      title: 'Mayan Museum of Cancun',
      summary:
      'See ancient Mayan artifacts and sculpture at the Mayan Museum, then walk through the archaeological site next door.',
      detail:
      'See ancient Mayan artifacts and sculpture at the Mayan Museum, then walk through the archaeological site next door.',
      image: ReserveImages.attractionMayanMuseum,
      mapQuery: 'Mayan Museum of Cancun',
    ),
  ];
}