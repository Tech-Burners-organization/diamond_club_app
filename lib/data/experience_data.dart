import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/experience_models.dart';

class ExperienceData {
  ExperienceData._();

  // TODO: API theke ashbe
  static List<EntertainmentItem> get entertainment => [
    EntertainmentItem(
      title: 'The After Party',
      summary:
      "As night falls, SO'OL beach club comes alive with vibrant DJ parties.",
      detail:
      'When the main event ends, the night is just beginning. DJ parties, hookah, disco, casino nights, and more await.',
      image: ImagesLink.after_party,
    ),
    EntertainmentItem(
      title: 'Fire Shows',
      summary: 'Incredible lineup of nightly entertainment',
      detail:
      'Feel the energy of the Riviera Maya with breathtaking fire performances.',
      image: ImagesLink.fire_show,
    ),
    EntertainmentItem(
      title: 'DJ Pinny & Yiddi',
      summary:
      'DJ Pinny & Yiddi are set to ignite the party and keep the celebration going.',
      detail:
      'DJ Pinny and DJ Yiddi are set to ignite the party and keep the celebration going all night long, with an unforgettable mix of music and energy.',
      image: ImagesLink.dj,
    ),
    EntertainmentItem(
      title: 'Kumzits with Nussi and Benyomin',
      summary: 'TBD',
      detail: 'Details coming soon.',
      image: ImagesLink.nussi,
    ),
    EntertainmentItem(
      title: 'Renowned Comedian Elon Gold',
      summary:
      'From his orthodox upbringing to being an NYU dropout, comedian Elon Gold brings a night of laughs.',
      detail:
      'From his orthodox upbringing to being an NYU dropout, comedian Elon Gold brings a night of laughs.',
      image: ImagesLink.comedian,
    ),
    EntertainmentItem(
      title: 'Concert',
      summary: 'TBD',
      detail: 'Details coming soon.',
      image: ImagesLink.concert,
    ),
  ];

  static List<KidsProgramItem> get kidsPrograms => [
    KidsProgramItem(
      title: 'Day Camp',
      summary:
      'An action-packed day camp schedule for all your kids, filled with exciting activities, events, sports, games, live shows, and entertainment, led by our incredible counselors.',
      detailTitle: 'DAY CAMP & TEEN PROGRAM',
      detailSummary:
      'An action-packed day camp schedule for all your kids, filled with exciting activities, events, sports, games, live shows, and entertainment, led by our incredible counselors.',
      // prothom image list er thumbnail ar details er main image hobe
      images: [
        ImagesLink.day_camp,
        ImagesLink.daycampfood,
      ],
      bodyTitle: 'Day Camp Program',
      body: const [
        TextBlock(
          text:
          'An unforgettable Passover experience for every age. We make sure every child—from our youngest guests to our teens—has a Passover filled with fun, friendship, adventure, and meaningful experiences.',
        ),
        TextBlock(
          heading: 'Day Camp Director — Shlomo Meisels',
          text:
          'Overseeing our complete children\'s program and ensuring an organized, exciting, and memorable experience from start to finish.',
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
          heading: 'Kids Day Camp',
          text:
          'Action-packed days filled with treasure hunts, arts & crafts, sports, pool activities, blowups, shows, competitions, themed entertainment, and more.',
        ),
        TextBlock(
          heading: 'Teen Program',
          text:
          'Dedicated programming created specifically for teens, including sports, social events, entertainment, outings, and activities designed for their age group.',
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
          heading: 'Camp Age Groups',
          text:
          'Infants — Ages 18m–2y\nToddlers — Ages 3–5\nChildren — Ages 6–9\nPre-Teens — Ages 10–12, with extended evening programming during Chol Hamoed\nTeens — Dedicated teen activities, sports, social events, and outings',
        ),
        TextBlock(
          heading: 'Children\'s Dining',
          text:
          'Delicious, kid-friendly meals are served nightly in our dedicated Children\'s Dining Room.\n\nOur convenient camp and dining hours are thoughtfully coordinated with the overall entertainment and activity schedule, giving parents time to relax and enjoy the program while the kids are having an incredible experience of their own.',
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
      "A free, responsible babysitting service will be available during camp hours in our special Toddler's Camp. Private babysitting is available for a fee.",
      detailTitle: 'Babysitting',
      detailSummary:
      "A free, responsible babysitting service will be available during camp hours in our special Toddler's Camp. Private babysitting is available for a fee.",
      images: [ImagesLink.baby_sitting],
    ),
  ];
}