import 'package:diamond_club/config/reserve_images.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/data/models/dining_models.dart';

/// Diamond Club Reserve er Wellness & Fitness ar Spa (St. Regis ar Edition).
/// Web: .../resorts/st-regis#wellness, .../st-regis/spa, .../edition#wellness, .../edition/spa
class ReserveWellnessData {
  ReserveWellnessData._();

  // ------------------------------------------------------------ Wellness & Fitness
  // Web e shudhu tab er nam ar ekta image ache. Protita tab er text/location/hours
  // ager data theke (Figma). Notun item gulor text web er tab screenshot pele milay nibo.
  static const String _classDesc =
      'Yoga classes, meditation, wellness workshops, and fitness classes.';

  static const String _comingSoon = 'Description coming soon.';

  static const List<ScheduleRow> _defaultSchedule = [
    ScheduleRow(days: 'Mon-Sun', hours: '09:00 AM-07:00 PM'),
  ];

  static WellnessItem _item(
      String title,
      String description,
      String image, {
        String location = 'Indoor',
        List<ScheduleRow> schedule = _defaultSchedule,
      }) {
    return WellnessItem(
      title: title,
      description: description,
      image: image,
      detail: PoolModel(
        name: title,
        location: location,
        locationDetail: location,
        about: description,
        images: [image],
        schedule: schedule,
      ),
    );
  }

  // St. Regis: web er tab order
  static List<WellnessSection> get stRegisWellness {
    const img = ReserveImages.stRegisWellness;
    return [
      WellnessSection(
        title: 'Wellness & Fitness',
        items: [
          _item('Salt & Soul Yoga', _classDesc, img, location: 'Beach'),
          _item(
            'Soak Rituals',
            'Indulge in a private wellness experience with our Soak Ritual.',
            img,
          ),
          _item('Meditation', _classDesc, img, location: 'Beach'),
          _item('Rola Spin Classes', _classDesc, img, location: 'Beach'),
          _item('HIIT · Pilates · Zumba', _classDesc, img, location: 'Beach'),
          _item('Latin Dance Classes', _classDesc, img, location: 'Beach'),
          _item('Aqua Zumba', _classDesc, img, location: 'Pool'),
          _item(
            'Athletic Club',
            'Stay active with our daily fitness classes, ranging from exercise classes to guided workouts.',
            img,
          ),
        ],
      ),
    ];
  }

  // Edition: web er tab order
  static List<WellnessSection> get editionWellness {
    const img = ReserveImages.editionWellness;
    return [
      WellnessSection(
        title: 'Wellness & Fitness',
        items: [
          _item('Salt & Soul Yoga', _classDesc, img, location: 'Beach'),
          _item('Rola Spin Classes', _classDesc, img, location: 'Beach'),
          _item('HIIT · Pilates · Zumba', _classDesc, img, location: 'Beach'),
          _item('Latin Dance Classes', _classDesc, img, location: 'Beach'),
          _item('Aqua Zumba', _classDesc, img, location: 'Pool'),
          _item('Meditation', _classDesc, img, location: 'Beach'),
          // Ei duita web er notun tab, text ekhono pai ni
          _item(
            'TechnoGym & Peloton Cardio',
            _comingSoon,
            img,
            schedule: const <ScheduleRow>[],
          ),
          _item(
            'Strength & Functional Training',
            _comingSoon,
            img,
            schedule: const <ScheduleRow>[],
          ),
        ],
      ),
    ];
  }

  // ------------------------------------------------------------------------ Spa
  // Web e hours e shudhu "8:00 AM – 11:00 PM", din er nam nai. "Daily" ami boshiyechi.
  static PoolModel get stRegisSpa => PoolModel(
    name: 'The Spa',
    location: 'Lower level, main building',
    locationDetail: 'Lower level, main building',
    about:
    'A sanctuary of calm with hydrotherapy pools, hammam and steam rooms, massages, facials and a full salon. Treatments can be booked through your concierge before or during your stay.\n\nTreatments & Facilities:\n• Massages\n• Steam room\n• Facials\n• Hydrotherapy pools\n• Hammam\n• Salon',
    images: [ReserveImages.stRegisSpaGallery],
    schedule: [ScheduleRow(days: 'Daily', hours: '8:00 AM – 11:00 PM')],
  );

  static PoolModel get editionSpa => PoolModel(
    name: 'The Spa',
    location: 'Lower level, main building',
    locationDetail: 'Lower level, main building',
    about:
    'The spa offers hydrotherapy pools, a Turkish hammam and steam rooms, alongside a beauty salon and body treatments rooted in time-honoured techniques.\n\nTreatments & Facilities:\n• Hydrotherapy pools\n• Beauty salon\n• Turkish hammam\n• Body treatments\n• Steam rooms\n• Spa rituals',
    images: [
      ReserveImages.editionSpa,
      ReserveImages.editionSpa3,
      ReserveImages.editionSpa4,
    ],
    schedule: [ScheduleRow(days: 'Daily', hours: '8:00 AM – 11:00 PM')],
  );
}