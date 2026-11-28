// Casa Nizuc er image web (dcvacations.com) theke download kore
// assets/images/casa_nizuc/ e rakhe, ar lib/config/casa_nizuc_images.dart generate kore.
//
// Run (project root theke):  fvm dart tool/fetch_casa_nizuc_images.dart
// Ager download kora file skip hoy. Kono image FAIL hole abar run koro.
import 'dart:io';

const String _base =
    'https://www.dcvacations.com/_next/image?url=%2F_next%2Fstatic%2Fmedia%2F';

const String _dir = 'assets/images/casa_nizuc';

/// hero, jeta boro dekhay, tar jonno boro size
const Set<String> _wide = {'hero'};

/// key -> web er file name
const Map<String, String> _images = {
  // Resort hero + discover tiles
  'hero': 'casa-1.10eq_dce03i5h.jpg',
  'pool': 'casa-nizuc-pool.446oo-xz3_qyk.jpg',
  'gallery27': 'casa-nizuc-gallery-27.0zr5bks9gqc4x.webp',
  'gallery00': 'casa-nizuc-gallery-00.15-g1t1ba_i7j.webp',

  // Pools & Beach
  'poolWaterSlide': 'casa-nizuc-water-slide-pool.04t71ixstd29t.webp',
  'gallery31': 'casa-nizuc-gallery-31.3etmdgml4cj74.webp',
  'gallery30': 'casa-nizuc-gallery-30.14di8xdvcnjff.webp',
  'gallery28': 'casa-nizuc-gallery-28.1s1fsrm0j_zlk.webp',
  'gallery29': 'casa-nizuc-gallery-29.16rqk0ipomp_s.webp',
  'gallery19': 'casa-nizuc-gallery-19.0pw-mal_188ke.webp',

  // Scholars
  'scholarMizrahi': 'reserve-scholar-michael-mizrahi.253slx43w66zg.png',

  // Rooms
  'roomKingBalcony': 'casa-nizuc-room-king-balcony.03_r6zon7q3q1.webp',
  'roomTwoDoubles': 'casa-nizuc-room-two-doubles.394flgwldtt9u.webp',
  'roomKingBath': 'casa-nizuc-room-king-bath.3suj7gt-rp3nh.webp',
  'roomSuiteLiving': 'casa-nizuc-room-suite-living.0bip52u8lka7c.webp',

  // Dining
  'diningMayim': 'casa-nizuc-dining-mayim.15fje6gfylk50.webp',
  'diningAshan': 'casa-nizuc-dining-ashan.3rl2z5wpyx70f.webp',
  'diningZait': 'casa-nizuc-dining-zait.255bh00zfvo9h.webp',
  'diningZaitTerrace': 'casa-nizuc-dining-zait-terrace.0gsfnt1s7n290.webp',
  'diningNoam': 'casa-nizuc-dining-noam.31j3xk409rcwy.webp',
  'diningOfek': 'casa-nizuc-dining-ofek.2lkozm9qe8gxu.webp',
  'diningMussa': 'casa-nizuc-dining-mussa.32qk9l12g5-up.webp',
  'diningGrandBallroom': 'casa-nizuc-dining-grand-ballroom.19uyhdm0m_i79.webp',
  'kosherSupervision': 'rabbi-nissim-hilu-one-kosher.0pgplvrp8t1do.jpg',
  'chefRogoff': 'chef-donny-rogoff-card.34_74g5ctk7b0.webp',

  // Program tiles
  'programEntertainment': 'reserve-entertainment-concert.0kelmhiscd3wr.jpg',
  'programKids': 'reserve-kids-program.148rm9wzjgxnc.png',
  'programScholars': 'reserve-scholars.22k1mywsy0i61.png',

  // Explore tiles
  'exploreAttractions': 'reserve-attractions.2ys04bgj5h29h.jpg',
  'beachClub': 'blue-beach-club.2o318c6barq43.jpg',
  'laAldea': 'blue-la-aldea.0i8c11ec0k6de.jpg',

  // Entertainment
  'entertainmentNightlife': 'reserve-entertainment-nightlife.3csq93xd6vjiv.png',
  'entertainmentFire': 'reserve-entertainment.02e3miyvwl43x.png',
  'entertainmentDj': 'reserve-entertainment-dj-pinny-yiddi.1ynre58muyjb9.png',

  // Kids
  'kidsBabysitting': 'reserve-babysitting.2536h34fe_224.png',

  // Attractions
  'attractionUnderwaterMuseum': 'reserve-attraction-underwater-museum.142jxy-tl9a6o.png',
  'attractionChichenItza': 'reserve-attraction-chichen-itza.41x57rvu61dx9.jpg',
  'attractionXplor': 'reserve-attraction-xplor.11_ra21m-8ysa.jpg',
  'attractionXcaret': 'reserve-attraction-xcaret.39fm--uqismmm.jpg',
  'attractionSanMiguelito': 'attraction-san-miguelito-ruins.26xf13_h_cxmh.webp',
  'attractionPlayaDelfines': 'attraction-playa-delfines.3dvxdysbi4prz.webp',
  'attractionLaIsla': 'attraction-la-isla-shopping-village.1x6xsnwy_bl23.webp',
  'attractionMayanMuseum': 'attraction-mayan-museum-cancun.1em1-iuxhrblq.webp',
  'attractionTorreEscenica': 'attraction-torre-escenica.3vwkc_ymaykkm.webp',
};

/// Web er "Resort Gallery" er image, web er order onujayi (43ta)
const List<String> _gallery = [
  'casa-nizuc-tower.0_bejnar1jet_.jpg',
  'casa-nizuc-gallery-00.15-g1t1ba_i7j.webp',
  'casa-nizuc-tower.41z_7dtywuomg.webp',
  'casa-nizuc-entrance.1gmg943cp5lqz.webp',
  'casa-nizuc-gallery-01.09-o6a3vgvl-t.webp',
  'casa-nizuc-gallery-02.407kyu5jbam7y.webp',
  'casa-nizuc-gallery-03.2y13enl67zg6p.webp',
  'casa-nizuc-gallery-04.17h7nwm5pkbhd.webp',
  'casa-nizuc-gallery-05.3f7xslit2bknf.webp',
  'casa-nizuc-gallery-06.029a0n9qerj4p.webp',
  'casa-nizuc-room-two-doubles.394flgwldtt9u.webp',
  'casa-nizuc-gallery-08.0ew2nxlggiw65.webp',
  'casa-nizuc-gallery-09.2dkea8pe7gkjz.webp',
  'casa-nizuc-room-suite-living.0bip52u8lka7c.webp',
  'casa-nizuc-room-king-bath.3suj7gt-rp3nh.webp',
  'casa-nizuc-room-king-balcony.03_r6zon7q3q1.webp',
  'casa-nizuc-gallery-13.0zbjds7h7bo92.webp',
  'casa-nizuc-gallery-14.2ked4t53ddg2l.webp',
  'casa-nizuc-dining-noam.31j3xk409rcwy.webp',
  'casa-nizuc-gallery-16.0prtksoem7xay.webp',
  'casa-nizuc-dining-zait-terrace.0gsfnt1s7n290.webp',
  'casa-nizuc-gallery-18.2fgs9bmhuu3mx.webp',
  'casa-nizuc-gallery-19.0pw-mal_188ke.webp',
  'casa-nizuc-dining-zait.255bh00zfvo9h.webp',
  'casa-nizuc-dining-ofek.2lkozm9qe8gxu.webp',
  'casa-nizuc-dining-mayim.15fje6gfylk50.webp',
  'casa-nizuc-dining-ashan.3rl2z5wpyx70f.webp',
  'casa-nizuc-dining-mussa.32qk9l12g5-up.webp',
  'casa-nizuc-gallery-25.0nki0hazj1ix9.webp',
  'casa-nizuc-gallery-26.1qls0962q1_et.webp',
  'casa-nizuc-gallery-27.0zr5bks9gqc4x.webp',
  'casa-nizuc-gallery-28.1s1fsrm0j_zlk.webp',
  'casa-nizuc-gallery-29.16rqk0ipomp_s.webp',
  'casa-nizuc-gallery-30.14di8xdvcnjff.webp',
  'casa-nizuc-gallery-31.3etmdgml4cj74.webp',
  'casa-nizuc-pool.446oo-xz3_qyk.jpg',
  'casa-nizuc-gallery-32.168cqdn1q9k4l.webp',
  'casa-nizuc-gallery-33.2pb03--rr2cg_.webp',
  'casa-nizuc-gallery-38.334zmhwp7s95k.webp',
  'casa-nizuc-gallery-39.1kp57ax_ytv7s.webp',
  'casa-nizuc-gallery-40.36u2brpc_dg8m.webp',
  'casa-nizuc-gallery-42.1a7z4ry9tmj63.webp',
  'casa-nizuc-gallery-43.1a7z4ry9tmj63.webp',
];

String? _findExisting(Directory dir, String key) {
  for (final e in dir.listSync()) {
    if (e is File) {
      final name = e.uri.pathSegments.last;
      if (name.startsWith('$key.')) return '$_dir/$name';
    }
  }
  return null;
}

/// Download kore save kore, path return kore. Fail hole null.
Future<String?> _download(
    HttpClient client,
    Directory dir,
    String key,
    String file,
    int width,
    ) async {
  final existing = _findExisting(dir, key);
  if (existing != null) {
    stdout.writeln('SKIP  $key (already ache)');
    return existing;
  }

  final url = Uri.parse('$_base$file&w=$width&q=75');
  try {
    final request = await client.getUrl(url);
    request.headers
      ..set(HttpHeaders.userAgentHeader, 'Mozilla/5.0')
      ..set(HttpHeaders.acceptHeader, 'image/jpeg,image/png,image/webp,*/*;q=0.5');
    final response = await request.close();

    if (response.statusCode != 200) {
      stderr.writeln('FAIL ${response.statusCode}  $key');
      await response.drain<void>();
      return null;
    }

    final mime = response.headers.contentType?.mimeType ?? '';
    final ext = switch (mime) {
      'image/webp' => 'webp',
      'image/png' => 'png',
      'image/jpeg' => 'jpg',
      _ => file.split('.').last,
    };

    final bytes = BytesBuilder();
    await for (final chunk in response) {
      bytes.add(chunk);
    }

    File('${dir.path}/$key.$ext').writeAsBytesSync(bytes.takeBytes());
    stdout.writeln('OK    $key.$ext');
    return '$_dir/$key.$ext';
  } catch (e) {
    stderr.writeln('FAIL  $key  ($e)');
    return null;
  }
}

Future<void> main() async {
  final outDir = Directory(_dir)..createSync(recursive: true);

  final client = HttpClient()
    ..connectionTimeout = const Duration(seconds: 20);

  final saved = <String, String>{};
  final galleryPaths = <String>[];
  var failed = 0;

  for (final entry in _images.entries) {
    final width = _wide.contains(entry.key) ? 1920 : 1080;
    final path = await _download(client, outDir, entry.key, entry.value, width);
    if (path == null) {
      failed++;
    } else {
      saved[entry.key] = path;
    }
  }

  for (var i = 0; i < _gallery.length; i++) {
    final key = 'resortGallery${(i + 1).toString().padLeft(2, '0')}';
    final path = await _download(client, outDir, key, _gallery[i], 1080);
    if (path == null) {
      failed++;
    } else {
      galleryPaths.add(path);
    }
  }

  client.close();

  final out = StringBuffer()
    ..writeln('// GENERATED by tool/fetch_casa_nizuc_images.dart. Hate edit korbe na.')
    ..writeln('class CasaNizucImages {')
    ..writeln('  CasaNizucImages._();')
    ..writeln();
  for (final e in saved.entries) {
    out.writeln("  static const String ${e.key} = '${e.value}';");
  }
  out
    ..writeln()
    ..writeln('  /// Web er Resort Gallery (web er order e)')
    ..writeln('  static const List<String> resortGallery = [');
  for (final p in galleryPaths) {
    out.writeln("    '$p',");
  }
  out
    ..writeln('  ];')
    ..writeln('}');

  File('lib/config/casa_nizuc_images.dart').writeAsStringSync(out.toString());

  stdout.writeln(
    '\nDone. images: ${saved.length}, gallery: ${galleryPaths.length}, failed: $failed',
  );
}