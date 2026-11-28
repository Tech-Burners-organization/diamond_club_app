// Diamond Club Reserve er image web (dcvacations.com) theke download kore
// assets/images/reserve/ e rakhe, ar lib/config/reserve_images.dart generate kore.
//
// Run (project root theke):  fvm dart tool/fetch_reserve_images.dart
// Ager download kora file skip hoy. Kono image FAIL hole abar run koro.
import 'dart:io';

const String _base =
    'https://dcvacations.com/_next/image?url=%2F_next%2Fstatic%2Fmedia%2F';

const String _dir = 'assets/images/reserve';

/// boro dekhay, tar jonno boro size
const Set<String> _wide = {'eventHero', 'stRegisHero', 'editionHero'};

/// key -> web er file name
const Map<String, String> _images = {
  // Event page
  'eventHero': 'reserve-intro-1.0gmnbbsgrhv39.jpg',
  'stayStRegis': 'passover-collection-diamond-club-reserve.0gje8n5rhhsfs.png',
  'stayEdition': 'reserve-edition-resort.021y1b262kmxr.png',

  // St. Regis hero + tiles
  'stRegisHero': 'stregis-7.2gsx1bi6u5ih5.jpg',
  'stRegisRooms': 'stregis-rooms-1.2oxm1adl2ohts.jpg',
  'stRegisPools': 'stregis-3.1lmur62ktui20.jpg',
  'stRegisWellness': 'stregis-wellness-1.44l6hhzzxf6is.jpg',
  'stRegisSpa': 'stregis-5.411l6ycpgl67r.jpg',
  'stRegisGallery': 'stregis-6.3qka-7keqqk4z.jpg',

  // St. Regis spa page gallery
  'stRegisSpaGallery': 'stregis-4.1u7ukhwfdmibd.jpg',

  // Edition hero + tiles
  'editionHero': 'edition-1.00j1n_h9hmks5.jpg',
  'editionRooms': 'edition-rooms-1.2gnpjznvrc8h_.jpg',
  'editionPools': 'edition-pools-1.0rj7tpjuk6jmm.jpg',
  'editionWellness': 'edition-wellness-2.3q1lu82f032d_.jpg',
  'editionSpa': 'edition-wellness-1.1cv7k0ec2_zhk.jpg',
  'editionGallery': 'edition-resort-gallery-1.2hpumiz0ltz5d.jpg',

  // Edition spa page gallery (editionSpa = prothom image)
  'editionSpa3': 'edition-wellness-3.0tt4-j6it9u8j.jpg',
  'editionSpa4': 'edition-wellness-4.02d1ismi0t12e.jpg',

  // Program tiles
  'programEntertainment': 'reserve-entertainment-concert.0kelmhiscd3wr.jpg',
  'programKids': 'reserve-kids-program.148rm9wzjgxnc.png',
  'programScholars': 'reserve-scholars.22k1mywsy0i61.png',
  'exploreAttractions': 'reserve-attractions.2ys04bgj5h29h.jpg',
  'kosherSupervision': 'rabbi-nissim-hilu-one-kosher.0pgplvrp8t1do.jpg',
  'chefRogoff': 'chef-donny-rogoff-card.34_74g5ctk7b0.webp',

  // Entertainment
  'entertainmentElonGold': 'reserve-entertainment-elon-gold.1e_4_9pil0rit.png',
  'entertainmentNightlife': 'reserve-entertainment-nightlife.3csq93xd6vjiv.png',
  'entertainmentFire': 'reserve-entertainment.02e3miyvwl43x.png',
  'entertainmentDj': 'reserve-entertainment-dj-pinny-yiddi.1ynre58muyjb9.png',

  // Kids
  'dayCampCollage': 'day-camp-collage.1wer0tbhcjs_h.png',
  'kidsBeachChessWide': 'reserve-kids-beach-chess-wide.09tcc734kqqep.jpg',
  'kidsWaterInflatables': 'reserve-kids-water-inflatables.1fpduusnmaiu_.jpg',
  'kidsBeachCornhole': 'reserve-kids-beach-cornhole.0kkg992nbksyw.jpg',
  'kidsBeachChessAction': 'reserve-kids-beach-chess-action.1ow7yuws3wn0v.jpg',
  'kidsBeachChessPortrait': 'reserve-kids-beach-chess-portrait.3_j3_x_7msoj_.jpg',
  'kidsBeachChessPlayers': 'reserve-kids-beach-chess-players.17ow_h4vr05of.jpg',
  'kidsBabysitting': 'reserve-babysitting.2536h34fe_224.png',

  // Scholars
  'scholarHajioff': 'rabbi-lawrence-hajioff-new.269jrbc8t4_ge.jpg',
  'scholarRubanowitz': 'reserve-scholar-chanan-gordon.3kgtrfa_54r4-.png',
  'scholarSaal': 'scholar-cantor-nissim-saal.0cpskq5y-9lca.webp',
  'scholarErickson': 'scholar-cameron-erickson.34puffm8ufpsd.webp',

  // Attractions
  'attractionUnderwaterMuseum': 'reserve-attraction-underwater-museum.142jxy-tl9a6o.png',
  'attractionChichenItza': 'reserve-attraction-chichen-itza.41x57rvu61dx9.jpg',
  'attractionXplor': 'reserve-attraction-xplor.11_ra21m-8ysa.jpg',
  'attractionXcaret': 'reserve-attraction-xcaret.39fm--uqismmm.jpg',
  'attractionCoba': 'attraction-coba-ruins.3xbdxyysdgwc7.webp',
  'attractionEkBalam': 'attraction-ek-balam.3vlz6ggetjxgh.webp',
  'attractionValladolid': 'attraction-valladolid.3-6g0qj_our0y.webp',
  'attractionSanMiguelito': 'attraction-san-miguelito-ruins.26xf13_h_cxmh.webp',
  'attractionPlayaDelfines': 'attraction-playa-delfines.3dvxdysbi4prz.webp',
  'attractionLaIsla': 'attraction-la-isla-shopping-village.1x6xsnwy_bl23.webp',
  'attractionMayanMuseum': 'attraction-mayan-museum-cancun.1em1-iuxhrblq.webp',
};

String? _findExisting(Directory dir, String key) {
  for (final e in dir.listSync()) {
    if (e is File) {
      final name = e.uri.pathSegments.last;
      final dot = name.lastIndexOf('.');
      if (dot > 0 && name.substring(0, dot) == key) return '$_dir/$name';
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

  client.close();

  final out = StringBuffer()
    ..writeln('// GENERATED by tool/fetch_reserve_images.dart. Hate edit korbe na.')
    ..writeln('class ReserveImages {')
    ..writeln('  ReserveImages._();')
    ..writeln();
  for (final e in saved.entries) {
    out.writeln("  static const String ${e.key} = '${e.value}';");
  }
  out.writeln('}');

  File('lib/config/reserve_images.dart').writeAsStringSync(out.toString());

  stdout.writeln('\nDone. images: ${saved.length}, failed: $failed');
}