const String _base =
    'https://www.dcvacations.com/_next/image?url=%2F_next%2Fstatic%2Fmedia%2F';

String _m(String file, {int w = 1080}) => '$_base$file&w=$w&q=75';

class WeddingVenue {
  const WeddingVenue({
    required this.name,
    required this.level,
    required this.levelShort,
    required this.tagline,
    required this.area,
    required this.description,
    required this.image,
    required this.highlights,
    required this.idealFor,
    required this.categories,
    this.cocktail,
    this.banquet,
    this.theater,
  });

  final String name;
  final String level;
  final String levelShort;
  final String tagline;
  final String area;
  final String description;
  final String image;
  final List<String> highlights;
  final List<String> idealFor;
  final List<String> categories;
  final int? cocktail;
  final int? banquet;
  final int? theater;
}

class DiningVenue {
  const DiningVenue({
    required this.name,
    required this.certification,
    required this.location,
    required this.kind,
    required this.description,
    required this.image,
    required this.bullets,
  });

  final String name;
  final String certification;
  final String location;
  final String kind;
  final String description;
  final String image;
  final List<String> bullets;
}

class RoomType {
  const RoomType({
    required this.name,
    required this.description,
    required this.image,
    required this.features,
    this.units,
    this.sqFt,
  });

  final String name;
  final String? units;
  final String? sqFt;
  final String description;
  final String image;
  final List<String> features;
}

class CapacityRow {
  const CapacityRow(
      this.space,
      this.level,
      this.sqFt,
      this.theater,
      this.school,
      this.uForm,
      this.cocktail,
      this.banquet, {
        this.isSub = false,
      });

  final String space;
  final String level;
  final String sqFt;
  final String theater;
  final String school;
  final String uForm;
  final String cocktail;
  final String banquet;
  final bool isSub;
}

class DirectoryLevel {
  const DirectoryLevel({
    required this.level,
    required this.title,
    required this.description,
    required this.bullets,
  });

  final String level;
  final String title;
  final String description;
  final List<String> bullets;
}

class WeddingsData {
  WeddingsData._();

  static const String brochureUrl =
      'https://www.dcvacations.com/documents/Casa-Nizuc-Wedding-Presentation.pdf';

  // 3rd-floor floor map: website theke original image download kore ei path e rakho
  //static const String floorMapAsset = 'assets/images/weddings_floor_map.png';

  static final String hero = _m('casa-nizuc-gallery-40.36u2brpc_dg8m.webp', w: 1920);
  static final String lobby = _m('casa-nizuc-gallery-05.3f7xslit2bknf.webp');
  static final String culinaryFire = _m('wedding-culinary-fire.3amhko0so75bv.jpeg');
  static final String roomsHeader = _m('casa-nizuc-room-king-balcony.03_r6zon7q3q1.webp');
  static final String map = _m('page_02.0cdd5dh24wro8.jpg');

  // ---------------------------------------------------------------- Overview

  static const String introQuote =
      'The ultimate coastal canvas to immortalize your love story. Framed by the raw '
      'beauty of the ocean on one side and the golden glow of the lagoon on the other, '
      'our exquisite, design-driven event spaces elevate your special day into an '
      'unforgettable masterpiece.';

  static const String introBody =
      'From intimate, free-spirited ceremonies to grand, high-energy celebrations, we '
      'blend breathtaking backdrops with curated, boutique sophistication, ensuring '
      'your beginning is just as captivating as the journey ahead.';

  static const String welcomeBody =
      'Your journey begins high above the coast on the 23rd floor, where our sky lobby '
      'welcomes guests with breathtaking, unobstructed ocean views. Designed with a '
      'seamless organic philosophy, the space flows naturally to immediately ease the '
      'mind, while lobby bar Mussa serves as the perfect venue to toast your arrival '
      'against a stunning marine backdrop.';

  static const List<(String, String)> highlights = [
    ('Glatt Kosher & Chalav Yisroel',
    'Glatt Kosher (Beit Yosef) meat and Chalav Yisroel dairy, across the resort\'s kosher dining venues.'),
    ('Ocean & Lagoon Panoramas',
    'The Caribbean Sea on one side and the golden glow of the Nichupté Lagoon on the other.'),
    ('On-Site Synagogue', 'Yuya Synagogue on the 3rd level, with seating for up to 25.'),
    ('Designed & Produced by Our Team',
    'Extraordinary celebrations designed and produced by our expert team.'),
    ('8 Minutes from the Airport', 'Blvd. Kukulcán km 23.2, in the Cancún Hotel Zone.'),
  ];

  // ------------------------------------------------------------------ Venues

  static const String filterAll = 'All Spaces';

  static const List<String> venueFilters = [
    filterAll,
    'Ceremonies & Chuppahs',
    'Banquets & Dancing',
    'Receptions & Pre-Function',
    'Sacred & Bridal Prep',
  ];

  static final List<WeddingVenue> venues = [
    WeddingVenue(
      name: 'Weddings Ceremony Sanctuary',
      level: '24th Level · Rooftop (Adults Only)',
      levelShort: '24th Level',
      tagline: 'The Rooftop Sanctuary for Your Ceremony',
      area: '3,767 sq. ft.',
      cocktail: 200,
      banquet: 150,
      description:
      'The Weddings Ceremony Sanctuary is on the 24th-level rooftop, the same level as Ofek and its sky pool. The rooftop is adults only.',
      image: _m('wedding-rooftop-sunset-ceremony.0jwvu-xhhjf3j.jpeg'),
      highlights: [
        '24th-level rooftop, adults only',
        'Beside Ofek and the sky pool',
        '200 guests for cocktails or 150 seated',
      ],
      idealFor: ['Ceremony', 'Cocktail Hour', 'Banquet'],
      categories: ['Ceremonies & Chuppahs'],
    ),
    WeddingVenue(
      name: 'The Grand Ballroom (Paloma & Cuco)',
      level: '3rd Level · Celebration Floor',
      levelShort: '3rd Level',
      tagline: 'Banquets and Dancing',
      area: '4,951 sq. ft.',
      cocktail: 450,
      banquet: 300,
      theater: 450,
      description:
      'The Grand Ballroom divides into two ballrooms, Paloma and Cuco, of 2,476 sq. ft. each. It sits on the 3rd level beside the Foyer and the Yuya Synagogue.',
      image: _m('wedding-ballroom-banquet.2z8jpqo1zng_b.jpeg'),
      highlights: [
        'Divides into Paloma and Cuco',
        '300 seated banquet or 450 cocktail',
        'Next to the Grand Foyer',
      ],
      idealFor: ['Wedding Banquets', 'Dancing', 'Receptions'],
      categories: ['Banquets & Dancing'],
    ),
    WeddingVenue(
      name: 'Grand Arrival Foyer',
      level: '3rd Level · Celebration Floor',
      levelShort: '3rd Level',
      tagline: 'Welcome Receptions and Cocktails',
      area: '2,153 sq. ft.',
      cocktail: 180,
      description:
      'The 3rd-level Foyer connects the Grand Ballroom, the Yuya Synagogue and the breakout rooms, and holds up to 180 for a cocktail reception.',
      image: _m('wedding-breakout-lounge-2.2h1kf_g-4x0wf.webp'),
      highlights: [
        'Connects the Ballroom, Synagogue and breakout rooms',
        '180 guests for a cocktail reception',
      ],
      idealFor: ['Welcome Reception', 'Cocktail Reception'],
      categories: ['Receptions & Pre-Function'],
    ),
    WeddingVenue(
      name: 'El Edén Garden Terrace',
      level: 'Ground Level · Eden Pools',
      levelShort: 'Ground Level',
      tagline: 'Open-Air Garden Terrace',
      area: '3,660 sq. ft.',
      cocktail: 300,
      banquet: 200,
      description:
      'El Edén Terrace is on the ground level, by the Eden pools and next to Âshân Steakhouse.',
      image: _m('wedding-garden-ceremony.0wgnr5r0u6jgg.jpeg'),
      highlights: [
        'Open-air terrace by the Eden pools',
        '300 guests for cocktails or 200 seated',
        'Next to Âshân Steakhouse',
      ],
      idealFor: ['Cocktail Hour', 'Dinner', 'Reception'],
      categories: ['Ceremonies & Chuppahs', 'Receptions & Pre-Function'],
    ),
    WeddingVenue(
      name: 'Yuya Synagogue',
      level: '3rd Level · Synagogue',
      levelShort: '3rd Level',
      tagline: 'The On-Site Synagogue',
      area: '312 sq. ft.',
      cocktail: 25,
      theater: 25,
      description:
      'Yuya is the synagogue inside the hotel, on the 3rd level beside the Foyer, with seating for up to 25.',
      image: _m('casa-nizuc-gallery-38.334zmhwp7s95k.webp'),
      highlights: [
        'On-site synagogue, 3rd level',
        'Seating for up to 25',
        'Beside the Grand Foyer',
      ],
      idealFor: ['Minyan', 'Prayer', 'Family Gatherings'],
      categories: ['Sacred & Bridal Prep'],
    ),
    WeddingVenue(
      name: 'Sky Court',
      level: '5th Level · Open Air',
      levelShort: '5th Level',
      tagline: 'The Largest Event Venue',
      area: '6,189 sq. ft.',
      cocktail: 450,
      banquet: 350,
      description:
      'Sky Court is the resort\'s largest event space, 6,189 sq. ft. on the 5th level. It also holds the resort\'s sports courts.',
      image: _m('casa-nizuc-gallery-26.1qls0962q1_et.webp'),
      highlights: [
        'Largest event venue, 6,189 sq. ft.',
        '450 guests for cocktails or 350 seated',
      ],
      idealFor: ['Large Celebrations', 'Banquet', 'Reception'],
      categories: ['Banquets & Dancing'],
    ),
    WeddingVenue(
      name: 'Motor Lobby & Grand Colonnade',
      level: '2nd Level · Main Entrance',
      levelShort: '2nd Level',
      tagline: 'The Main Entrance',
      area: '4,682 sq. ft.',
      cocktail: 350,
      banquet: 250,
      description:
      'The Motor Lobby is the resort\'s main entrance on the 2nd level, with the concierge, the tour desks and Noam. It is also used as an event space.',
      image: _m('casa-nizuc-gallery-06.029a0n9qerj4p.webp'),
      highlights: [
        'Main entrance and Grand Colonnade',
        '350 guests for cocktails or 250 seated',
      ],
      idealFor: ['Arrival', 'Cocktail Reception'],
      categories: ['Receptions & Pre-Function'],
    ),
    WeddingVenue(
      name: 'Breakout Rooms & Boardroom',
      level: '3rd Level · Meeting Wing',
      levelShort: '3rd Level',
      tagline: 'Canario, Gaviota and the Toh Boardroom',
      area: '1,550 sq. ft.',
      cocktail: 110,
      banquet: 60,
      description:
      'Canario (624 sq. ft.) and Gaviota (614 sq. ft.) are the 3rd-level breakout rooms; Toh (312 sq. ft.) is the boardroom. The Wedding Showroom is on the same level.',
      image: _m('wedding-breakout-lounge-1.1h56ge90tb1c0.webp'),
      highlights: [
        'Canario, 624 sq. ft.',
        'Gaviota, 614 sq. ft.',
        'Toh Boardroom, 312 sq. ft.',
      ],
      idealFor: ['Breakout Meetings', 'Preparation', 'Small Gatherings'],
      categories: ['Sacred & Bridal Prep'],
    ),
  ];

  // ---------------------------------------------------------------- Culinary

  static const String culinaryLead =
      'From prime cuts to oceanfront sips, our curated dining concepts cater to every '
      'craving, day and night. Elevating our culinary narrative to new heights, we '
      'proudly feature dedicated premium venues with specialized Kosher dining.';

  static const String culinaryIntro =
      'Seamlessly blending gourmet innovation with strict tradition, our offerings '
      'include certified Glatt Kosher (Beit Yosef) specialties and Chalav Yisroel '
      'options, ensuring an uncompromising, world-class gastronomic experience for '
      'every discerning palate.';

  static const String beverageCallout =
      'Upgrade your stay with Casa Nizuc\'s premium beverage experience, creating the '
      'feel of a luxury all-inclusive resort while preserving the exclusivity of our '
      'hospitality program.';

  static final List<DiningVenue> dining = [
    DiningVenue(
      name: 'Âshân Steakhouse',
      certification: 'Glatt Kosher (Beit Yosef)',
      location: 'Ground Floor',
      kind: 'Signature Glatt Kosher Steakhouse',
      description:
      'A sophisticated, upscale steakhouse showcasing premium USDA Prime meats, handcrafted appetizers, exceptional global wines, and a refined evening dining atmosphere.',
      image: _m('casa-nizuc-dining-ashan.3rl2z5wpyx70f.webp'),
      bullets: ['Premium USDA Prime meats', 'Global wines', 'Banquet capacity: 80'],
    ),
    DiningVenue(
      name: 'Zait Mediterranean',
      certification: 'Glatt Kosher (Beit Yosef)',
      location: '23rd Floor',
      kind: 'Mediterranean Glatt Kosher Panoramic Restaurant',
      description:
      'Perched on the 23rd floor, Zait pairs breathtaking, panoramic Caribbean views and hotel zone skyline with authentic Mediterranean cuisine. It is also home to Casa Nizuc\'s exclusive, curated Wine Cellar.',
      image: _m('casa-nizuc-dining-zait.255bh00zfvo9h.webp'),
      bullets: [
        'Panoramic Caribbean views',
        'Casa Nizuc\'s Wine Cellar',
        'Banquet capacity: 90',
      ],
    ),
    DiningVenue(
      name: 'Mayim Dairy Kitchen',
      certification: 'Chalav Yisroel',
      location: '4th Level',
      kind: 'Contemporary Three Meal Dairy Kitchen',
      description:
      'The only kosher certified international breakfast buffet at the destination, including homemade breads and pastries, a show cooking station, and a complete variety of daily Caribbean fruit and Mexican specialties. For lunch and dinner: fresh fish, artisan hand-rolled pastas, gourmet salads, handcrafted desserts, and seasonal chef-inspired specialties.',
      image: _m('casa-nizuc-dining-mayim.15fje6gfylk50.webp'),
      bullets: ['Breakfast, lunch and dinner', 'Show cooking station', 'Banquet capacity: 200'],
    ),
    DiningVenue(
      name: 'Ofek Rooftop Sky Lounge',
      certification: 'Glatt Kosher',
      location: '24th Level',
      kind: 'Adults-Only Glatt Kosher Rooftop Sky Pool & Lounge',
      description:
      'A sophisticated rooftop sanctuary offering handcrafted mixology cocktails, a premium bites menu, endless ocean views, luxury private lounges, and an elegant, high-energy social atmosphere.',
      image: _m('casa-nizuc-dining-ofek.2lkozm9qe8gxu.webp'),
      bullets: [
        'Rooftop sky pool',
        'Handcrafted cocktails',
        'Beside the Weddings Ceremony Sanctuary',
      ],
    ),
    DiningVenue(
      name: 'Noam Coffee House',
      certification: 'Chalav Yisroel',
      location: '2nd Level',
      kind: 'Artisan Coffee House & Ice Cream Parlor',
      description:
      'Your daily stop for fresh pastries, gourmet sandwiches, expert espresso and specialty coffees, fresh juices, and premium grab-and-go and ice cream selections served throughout the day.',
      image: _m('casa-nizuc-dining-noam.31j3xk409rcwy.webp'),
      bullets: ['Pastries and sandwiches', 'Specialty coffees', 'Grab-and-go and ice cream'],
    ),
    DiningVenue(
      name: 'La Boya Poolside',
      certification: 'Kosher',
      location: 'Ground Level',
      kind: 'Casual Poolside Snack Bar',
      description:
      'Casual poolside snack a la carte, serving curated salads, hamburgers, home made pizzas and Mexican antojitos in the Eden heart right by the water.',
      image: _m('casa-nizuc-gallery-19.0pw-mal_188ke.webp'),
      bullets: ['Salads and hamburgers', 'Home made pizzas', 'Mexican antojitos'],
    ),
    DiningVenue(
      name: 'Mussa Lobby Bar',
      certification: 'Kosher',
      location: '23rd Floor',
      kind: 'Lobby & Sports Bar',
      description:
      'Our Lobby & Sports bar offers you the perfect prelude to your stay. Sip craft cocktails at our 23rd-floor lobby bar, where organic design meets breathtaking marine views for a truly sophisticated welcome.',
      image: _m('casa-nizuc-dining-mussa.32qk9l12g5-up.webp'),
      bullets: ['23rd-floor lobby bar', 'Craft cocktails', 'Marine views'],
    ),
  ];

  // ------------------------------------------------------------------- Rooms

  static const String roomsLead =
      'Each of our guestrooms is a uniquely curated canvas of coastal character, '
      'capturing the independent spirit of our destination through captivating '
      'design, expressive details, and effortless comfort.';

  static const String roomsBody =
      'Framed by floor-to-ceiling perspectives, every sanctuary offers a guaranteed '
      'view of nature\'s finest work, whether waking up to the endless azure of the '
      'open ocean or winding down to the mesmerizing, golden sunsets over the serene '
      'lagoon.';

  static final List<RoomType> rooms = [
    RoomType(
      name: 'Master Suites',
      units: '46 Units',
      sqFt: '775 sq. ft.',
      description:
      'The pinnacle of our design narrative. These grand, light-filled sanctuaries boast an expansive, independent living room, offering statement spaces curated for travelers who demand an uncompromising sense of place and the absolute finest in coastal lifestyle.',
      image: _m('wedding-master-suite-bed.04pl9to6y8tpc.jpeg'),
      features: ['Expansive, independent living room'],
    ),
    RoomType(
      name: 'Junior Suites',
      units: '17 Units',
      sqFt: '614 sq. ft.',
      description:
      'An experiential layout designed to blur the lines between relaxation and indulgence. These oversized suites feature a distinct, separate living room area, presenting fluid environments to lounge, host, or simply get lost in the surrounding views.',
      image: _m('wedding-junior-suite.3fil3o_wlblww.jpeg'),
      features: ['Separate living room area'],
    ),
    RoomType(
      name: 'Deluxe Rooms',
      units: '154 Units',
      sqFt: '398 sq. ft.',
      description:
      'Our most expansive category, where space meets thoughtful, expressive design. These guestrooms marry elevated comfort with curated details, offering a sophisticated home base for your coastal escape.',
      image: _m('casa-nizuc-room-king-balcony.03_r6zon7q3q1.webp'),
      features: ['King or two double beds'],
    ),
    RoomType(
      name: 'Classic Rooms',
      units: '17 Units',
      sqFt: '334 sq. ft.',
      description:
      'Intimate, design-forward sanctuaries meticulously crafted for the modern wanderer, blending tactile organic textures with a vibrant boutique aesthetic.',
      image: _m('wedding-classic-room.126izhrd-pcmu.jpeg'),
      features: ['Queen or double bed'],
    ),
    RoomType(
      name: 'Family Suites (Composite Suites)',
      units: 'Two Connected Units',
      description:
      'The ultimate high-design retreat for multigenerational travelers. Artfully structured as a two-unit connected sanctuary, these suites offer the perfect harmony of togetherness and privacy.',
      image: _m('wedding-family-suite.2bps26cx4wwff.jpeg'),
      features: ['Two connected units', 'Togetherness and privacy'],
    ),
  ];

  // ---------------------------------------------------------------- Capacity

  static const List<String> capacityTabs = [
    'Capacity Specifications Table',
    '3rd-Floor Celebration Center Layout',
    'Multi-Level Resort Directory',
  ];

  static const List<CapacityRow> capacities = [
    CapacityRow('Grand Ballroom', '3rd', '4,951', '450', '230', '100', '450', '300'),
    CapacityRow('Cuco Ballroom', '3rd', '2,476', '225', '115', '50', '225', '150', isSub: true),
    CapacityRow('Paloma Ballroom', '3rd', '2,476', '225', '115', '50', '225', '150', isSub: true),
    CapacityRow('Grand Foyer', '3rd', '2,153', '—', '—', '—', '180', '—'),
    CapacityRow('Yuya Synagogue', '3rd', '312', '25', '15', '12', '25', '—'),
    CapacityRow('Canario Suite', '3rd', '624', '50', '25', '15', '55', '30'),
    CapacityRow('Gaviota Suite', '3rd', '614', '50', '25', '15', '55', '30'),
    CapacityRow('Toh Boardroom', '3rd', '312', '—', '10', '—', '—', '—'),
    CapacityRow('El Edén Terrace', 'Ground', '3,660', '—', '—', '—', '300', '200'),
    CapacityRow('Rooftop Ceremony Sanctuary', '24th', '3,767', '—', '—', '—', '200', '150'),
    CapacityRow('Sky Court', '5th', '6,189', '—', '—', '—', '450', '350'),
    CapacityRow('Motor Lobby', '2nd', '4,682', '—', '—', '—', '350', '250'),
    CapacityRow('Mayim Dining Room', '4th', '3,444', '—', '—', '—', '—', '200'),
    CapacityRow('Zait (+ Wine Cellar)', '23rd', '2,207 + 290', '—', '—', '—', '—', '90'),
    CapacityRow('Âshân Steakhouse', 'Ground', '1,830', '—', '—', '—', '—', '80'),
  ];

  static const List<(int, String)> floorLegend = [
    (0xFFF6C9BB, 'Grand Ballroom (4,951 sqft)'),
    (0xFFFBE3D0, 'Grand Foyer (2,153 sqft)'),
    (0xFFC8923B, 'Yuya Synagogue (312 sqft)'),
    (0xFFEBC0C0, 'Canario & Gaviota Suites'),
  ];

  static const List<DirectoryLevel> directory = [
    DirectoryLevel(
      level: 'GROUND FLOOR',
      title: 'El Edén Pools & Âshân Steakhouse',
      description:
      'Tropical garden enclave, lagoon pools, water slides, swim-up bar, and our signature steakhouse.',
      bullets: [
        'Main Resort Pool & Hot Tub',
        'Family Pool with Water Games & Water Slides',
        'Âshân Glatt Kosher Steakhouse',
        'Barawa Pool Bar & La Boya Poolside Snack',
        'The Cave Entertainment Zone & Jungle Paths',
      ],
    ),
    DirectoryLevel(
      level: '2ND LEVEL',
      title: 'Motor Lobby & Grand Colonnade',
      description:
      'Arrival colonnade, guest reception, concierge, and artisanal coffee house.',
      bullets: [
        'Main Entrance & Grand Colonnade',
        'Noam Coffee House & Ice Cream Parlor (Chalav Yisroel)',
        'Concierge Express & Lounge Area',
        'Tour Desks & Boutique Convenience Shop',
      ],
    ),
    DirectoryLevel(
      level: '3RD LEVEL',
      title: 'Celebration Center & Yuya Synagogue',
      description:
      'The primary event hub housing our grand ballrooms, dedicated synagogue, and bridal suites.',
      bullets: [
        'Grand Ballroom (4,951 sq. ft. · Paloma & Cuco)',
        'Grand Arrival Foyer (2,153 sq. ft.)',
        'Yuya Synagogue (dedicated on-site prayer sanctuary)',
        'Canario & Gaviota Bridal / Groom Preparation Suites',
        'Toh Boardroom & Wedding Showroom',
        'Fitness Gym & Dribblers Family Club',
      ],
    ),
    DirectoryLevel(
      level: '4TH LEVEL',
      title: 'Mayim Three-Meal Kitchen',
      description:
      'Dedicated culinary level featuring our expansive international dairy kitchen.',
      bullets: [
        'Mayim Three-Meal Dairy Kitchen (Chalav Yisroel)',
        'International Breakfast Buffet & Live Show Cooking',
        'Fresh Fish & Artisan Pasta Specialties (Capacity: 200 banquet)',
      ],
    ),
    DirectoryLevel(
      level: '5TH LEVEL',
      title: 'Summit Court & Sky Court',
      description:
      'Open-air elevated arena for grand receptions, live concerts, and sports celebrations.',
      bullets: [
        'Sky Court Celebration Arena (6,189 sq. ft. · 450 cocktail / 350 banquet)',
        'Summit Court Sports Club & Open-Air Viewing Platform',
      ],
    ),
    DirectoryLevel(
      level: '23RD LEVEL',
      title: 'Sky Lobby, Zait & Mussa',
      description:
      'High-altitude guest reception with panoramic ocean vistas, Mediterranean dining, and wine cellar.',
      bullets: [
        '23rd Floor Oceanfront Sky Lobby & Reception',
        'Zait Mediterranean Glatt Kosher Restaurant & Curated Wine Cellar',
        'Mussa Lobby & Sports Bar with Craft Mixology',
      ],
    ),
    DirectoryLevel(
      level: '24TH LEVEL (ROOFTOP)',
      title: 'Weddings Ceremony Sanctuary & Ofek Sky Lounge',
      description:
      'The highest peak of the resort: an adults-only open-air sanctuary overlooking sea and lagoon.',
      bullets: [
        'Weddings Ceremony Sanctuary (3,767 sq. ft. · Sunset Chuppah)',
        'Ofek Adults-Only Rooftop Sky Pool & Cocktail Lounge',
        'Unobstructed 360-degree Caribbean & Lagoon Panoramas',
      ],
    ),
  ];

  // ----------------------------------------------------------------- Gallery

  static final List<String> gallery = [
    _m('wedding-rooftop-sunset-ceremony.0jwvu-xhhjf3j.jpeg'),
    _m('casa-nizuc-gallery-40.36u2brpc_dg8m.webp'),
    _m('wedding-garden-ceremony.0wgnr5r0u6jgg.jpeg'),
    _m('wedding-ballroom-banquet.2z8jpqo1zng_b.jpeg'),
    _m('casa-nizuc-gallery-39.1kp57ax_ytv7s.webp'),
    _m('casa-nizuc-gallery-38.334zmhwp7s95k.webp'),
    _m('wedding-culinary-fire.3amhko0so75bv.jpeg'),
    _m('casa-nizuc-dining-zait.255bh00zfvo9h.webp'),
    _m('casa-nizuc-dining-ashan.3rl2z5wpyx70f.webp'),
    _m('wedding-mussa-bar.2g003es9nr199.jpeg'),
    _m('casa-nizuc-gallery-05.3f7xslit2bknf.webp'),
    _m('casa-nizuc-gallery-03.2y13enl67zg6p.webp'),
    _m('wedding-master-suite-bed.04pl9to6y8tpc.jpeg'),
    _m('casa-nizuc-gallery-43.1a7z4ry9tmj63.webp'),
  ];

  // ---------------------------------------------------------------- Location

  static const String address =
      'Blvd. Kukulcán km 23.2, Zona Hotelera, 77500. Cancún, Quintana Roo, Mexico';

  static const List<(String, String)> distances = [
    ('8 Min', 'Cancún International Airport (CUN)'),
    ('10 Min', 'El Tinto Golf Course'),
    ('12 Min', 'Cancún Downtown'),
  ];

  static const List<(String, String)> includes = [
    ('Kosher Dining Program',
    'Glatt Kosher (Beit Yosef) meat and Chalav Yisroel dairy at the resort\'s kosher dining venues.'),
    ('On-Site Synagogue',
    'Yuya Synagogue on the 3rd level, beside the Grand Foyer, with seating for up to 25.'),
    ('Ceremony & Reception Venues',
    'From the rooftop Weddings Ceremony Sanctuary to the Grand Ballroom (up to 450 for cocktails) and Sky Court (up to 450).'),
    ('Ultimate Luxury Beverage Experience',
    'Casa Nizuc\'s premium beverage experience, creating the feel of a luxury all-inclusive resort.'),
  ];
}