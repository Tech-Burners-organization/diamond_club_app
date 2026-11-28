// Diamond Club Reserve er Rooms & Suites (St. Regis ar Edition) web theke nea:
//  - protita room page theke text, size, view, bedding, features parse kore
//  - image download kore assets/images/reserve_rooms/ e rakhe
//  - lib/data/reserve_rooms_data.dart (RoomModel list) generate kore
//
// Run (project root theke):  fvm dart tool/fetch_reserve_rooms.dart
// Ager download kora image skip hoy. WARN dekhale output ta amake pathao.
import 'dart:convert';
import 'dart:io';

const String _site = 'https://dcvacations.com';
const String _base =
    '$_site/offerings/passover-collection-2027/programs/diamond-club-reserve/resorts';
const String _imgBase = '$_site/_next/image?url=%2F_next%2Fstatic%2Fmedia%2F';
const String _dir = 'assets/images/reserve_rooms';
const String _out = 'lib/data/reserve_rooms_data.dart';

/// resort key -> generated getter nam
const Map<String, String> _getterNames = {
  'st-regis': 'stRegisRooms',
  'edition': 'editionRooms',
};

/// Resort er room image er file name je prefix diye shuru hoy.
/// Eta diye header er logo gulo bad jay.
const Map<String, String> _imagePrefix = {
  'st-regis': 'stregis',
  'edition': 'edition',
};

/// Web er order e room slug
const Map<String, List<String>> _rooms = {
  'st-regis': [
    'grand-luxe-guest-room',
    'deluxe-room-two-beds-ocean-view-terrace',
    'grand-room-two-beds-ocean-view-private-pool',
    'deluxe-room-one-bed-ocean-view-terrace',
    'studio-one-bed-ocean-view-corner',
    'grand-room-one-bed-ocean-view-private-pool',
    'suite-one-bed-ocean-view-bathtub',
    'suite-one-bed-ocean-view-terrace',
    'suite-one-bed-ocean-view-corner',
    'suite-one-bed-ocean-view-private-pool',
    'john-jacob-astor-suite',
    'suite-one-bed-ocean-view',
    'caroline-astor-suite',
    'presidential-suite',
    'room-one-bed-ocean-view-corner',
  ],
  'edition': [
    'deluxe-king',
    'deluxe-queen',
    'ocean-view-king',
    'premier-king',
    'premier-queen',
    'premier-ocean-view-king',
    'premier-ocean-view-queen',
    'ocean-view-suite',
    'plunge-pool-suite',
    'superior-suite',
    'beachfront-premier-room',
    'ocean-view-jade-suite',
    'ocean-view-obsidian-suite',
    'connecting-suite',
    'connecting-suite-private-pool',
    'superior-connecting-suite',
    'jade-connecting-suite',
    'obsidian-connecting-suite',
    'edition-suite',
  ],
};

const Set<String> _labels = {
  'Room Size',
  'View',
  'Bedding',
  'Guests',
  'Max Occupancy',
};

class _Resp {
  _Resp(this.bytes, this.mime);
  final List<int> bytes;
  final String mime;
}

class _Room {
  String slug = '';
  String name = '';
  String size = '';
  String view = '';
  String bedding = '';
  String guests = '';
  String about = '';
  final List<String> images = [];
  final Map<String, List<String>> sections = {};
}

Future<_Resp?> _get(HttpClient client, Uri url) async {
  try {
    final req = await client.getUrl(url);
    req.headers
      ..set(HttpHeaders.userAgentHeader, 'Mozilla/5.0')
      ..set(HttpHeaders.acceptHeader,
          'text/html,image/jpeg,image/png,image/webp,*/*;q=0.5');
    final res = await req.close();
    if (res.statusCode != 200) {
      await res.drain<void>();
      return null;
    }
    final b = BytesBuilder();
    await for (final c in res) {
      b.add(c);
    }
    return _Resp(b.takeBytes(), res.headers.contentType?.mimeType ?? '');
  } catch (_) {
    return null;
  }
}

String _decode(String s) {
  var r = s
      .replaceAll('&quot;', '"')
      .replaceAll('&#x27;', "'")
      .replaceAll('&#39;', "'")
      .replaceAll('&apos;', "'")
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&rsquo;', '’')
      .replaceAll('&lsquo;', '‘')
      .replaceAll('&ndash;', '–')
      .replaceAll('&mdash;', '—');
  r = r.replaceAllMapped(
    RegExp(r'&#x([0-9a-fA-F]+);'),
        (m) => String.fromCharCode(int.parse(m.group(1)!, radix: 16)),
  );
  r = r.replaceAllMapped(
    RegExp(r'&#(\d+);'),
        (m) => String.fromCharCode(int.parse(m.group(1)!)),
  );
  return r.replaceAll('&amp;', '&');
}

String _collapse(String s) => s.replaceAll(RegExp(r'\s+'), ' ').trim();

String _text(String htmlFragment) =>
    _collapse(_decode(htmlFragment.replaceAll(RegExp(r'<[^>]+>'), ' ')));

String _cleanHtml(String html) => html
    .replaceAll(RegExp(r'<script[\s\S]*?</script>'), '')
    .replaceAll(RegExp(r'<style[\s\S]*?</style>'), '')
    .replaceAll(RegExp(r'<!--[\s\S]*?-->'), '');

_Room _parse(String slug, String rawHtml, String imagePrefix) {
  final room = _Room()..slug = slug;
  final html = _cleanHtml(rawHtml);

  // Nam: prothom <h1>
  final h1 = RegExp(r'<h1[^>]*>([\s\S]*?)</h1>').firstMatch(html);
  if (h1 != null) room.name = _text(h1.group(1)!);

  // Heading gulo (h2/h3)
  final headings = RegExp(r'<h[23][^>]*>([\s\S]*?)</h[23]>')
      .allMatches(html)
      .map((m) => _text(m.group(1)!))
      .toSet();

  // Prottek text node alada line e
  final lines = _decode(html.replaceAll(RegExp(r'<[^>]+>'), '\n'))
      .split('\n')
      .map(_collapse)
      .where((l) => l.isNotEmpty)
      .toList();

  // Label -> value
  for (var i = 0; i < lines.length - 1; i++) {
    final l = lines[i];
    if (!_labels.contains(l)) continue;
    final next = lines[i + 1];
    final value = _labels.contains(next) || headings.contains(next) ? '' : next;
    switch (l) {
      case 'Room Size':
        room.size = value;
      case 'View':
        room.view = value;
      case 'Bedding':
        room.bedding = value;
      case 'Guests':
      case 'Max Occupancy':
        room.guests = value;
    }
  }

  // Section gulo
  String? current;
  for (final l in lines) {
    if (headings.contains(l)) {
      current = l;
      room.sections.putIfAbsent(l, () => []);
    } else if (current != null) {
      room.sections[current]!.add(l);
    }
  }

  // About
  final aboutKey = room.sections.keys.firstWhere(
        (k) => k.toLowerCase().startsWith('about'),
    orElse: () => '',
  );
  if (aboutKey.isNotEmpty) room.about = room.sections[aboutKey]!.join('\n\n');

  // Image: DOM order e unique
  final all = <String>[];
  for (final m in RegExp(
    r'static(?:%2F|/)media(?:%2F|/)([A-Za-z0-9_.\-]+?\.(?:webp|jpe?g|png))',
  ).allMatches(html)) {
    final f = m.group(1)!;
    if (!all.contains(f)) all.add(f);
  }

  // Shudhu ei resort er room image. Header er logo gulo bad jay.
  final roomImages =
  all.where((f) => f.toLowerCase().startsWith(imagePrefix)).toList();
  room.images.addAll(
    roomImages.isNotEmpty
        ? roomImages
        : all.where((f) => !f.toLowerCase().contains('logo')),
  );

  return room;
}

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

Future<String?> _downloadImage(
    HttpClient client,
    Directory dir,
    String file,
    ) async {
  final key = file.substring(0, file.lastIndexOf('.'));
  final existing = _findExisting(dir, key);
  if (existing != null) return existing;

  final res = await _get(client, Uri.parse('$_imgBase$file&w=1080&q=75'));
  if (res == null) {
    stderr.writeln('  FAIL image $file');
    return null;
  }
  final ext = switch (res.mime) {
    'image/webp' => 'webp',
    'image/png' => 'png',
    'image/jpeg' => 'jpg',
    _ => file.split('.').last,
  };
  File('${dir.path}/$key.$ext').writeAsBytesSync(res.bytes);
  return '$_dir/$key.$ext';
}

/// Dart single-quoted string literal
String _q(String s) {
  final e = s
      .replaceAll(r'\', r'\\')
      .replaceAll("'", r"\'")
      .replaceAll(r'$', r'\$')
      .replaceAll('\r', '')
      .replaceAll('\n', r'\n');
  return "'$e'";
}

String _list(List<String> items, String indent) {
  if (items.isEmpty) return 'const <String>[]';
  final b = StringBuffer('[\n');
  for (final i in items) {
    b.writeln('$indent  ${_q(i)},');
  }
  b.write('$indent]');
  return b.toString();
}

String _sqFt(String raw) {
  final m = RegExp(r'([\d,\.]+)\s*sq\.?\s*ft', caseSensitive: false).firstMatch(raw);
  return m == null ? raw : '${m.group(1)} Sq Ft.';
}

String _sqM(String raw) {
  final m = RegExp(r'([\d,\.]+)\s*sq\.?\s*m', caseSensitive: false).firstMatch(raw);
  return m == null ? '' : '${m.group(1)} Sq M.';
}

String _roomCode(_Room r, List<String> imagePaths) {
  final bedHeads = r.sections.keys
      .where((k) => k.toLowerCase().contains('bedding'))
      .toList();
  final bathHeads =
  r.sections.keys.where((k) => k.toLowerCase().contains('bath')).toList();
  final skip = <String>{
    ...bedHeads,
    ...bathHeads,
    ...r.sections.keys.where((k) {
      final l = k.toLowerCase();
      return l.startsWith('about') || l.contains('gallery');
    }),
  };

  final beds = <String>[
    for (final h in bedHeads) ...r.sections[h]!,
  ];
  if (beds.isEmpty) {
    if (r.bedding.isNotEmpty) beds.add('Bedding: ${r.bedding}');
    if (r.guests.isNotEmpty) beds.add('Guests: ${r.guests}');
  }

  final baths = <String>[
    for (final h in bathHeads) ...r.sections[h]!,
  ];

  final features = <String>[
    for (final k in r.sections.keys)
      if (!skip.contains(k)) ...r.sections[k]!,
  ];

  const ind = '        ';
  final b = StringBuffer()
    ..writeln('    RoomModel(')
    ..writeln('      name: ${_q(r.name)},')
    ..writeln('      beds: ${_q(r.bedding)},')
    ..writeln('      view: ${_q(r.view)},')
    ..writeln('      sqFt: ${_q(_sqFt(r.size))},')
    ..writeln('      sqM: ${_q(_sqM(r.size))},')
    ..writeln('      about: ${_q(r.about)},')
    ..writeln('      images: [');
  for (final p in imagePaths) {
    b.writeln("$ind  RoomImage(category: 'Overview', image: ${_q(p)}),");
  }
  b
    ..writeln('      ],')
    ..writeln('      bedsAndBedding: ${_list(beds, '      ')},')
    ..writeln('      roomFeatures: ${_list(features, '      ')},')
    ..writeln('      bathFeatures: ${_list(baths, '      ')},')
    ..writeln('    ),');
  return b.toString();
}

Future<void> main() async {
  final dir = Directory(_dir)..createSync(recursive: true);
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 20);

  final out = StringBuffer()
    ..writeln('// GENERATED by tool/fetch_reserve_rooms.dart. Hate edit korbe na.')
    ..writeln("import 'package:diamond_club/data/models/room_models.dart';")
    ..writeln()
    ..writeln('class ReserveRoomsData {')
    ..writeln('  ReserveRoomsData._();')
    ..writeln();

  var warnings = 0;
  var roomCount = 0;
  var imageCount = 0;

  for (final resort in _rooms.entries) {
    out.writeln('  static List<RoomModel> get ${_getterNames[resort.key]} => [');

    for (final slug in resort.value) {
      final res = await _get(
        client,
        Uri.parse('$_base/${resort.key}/rooms/$slug'),
      );
      if (res == null) {
        stderr.writeln('FAIL page ${resort.key}/$slug');
        warnings++;
        continue;
      }

      final room = _parse(
        slug,
        utf8.decode(res.bytes, allowMalformed: true),
        _imagePrefix[resort.key]!,
      );

      final missing = <String>[
        if (room.name.isEmpty) 'name',
        if (room.size.isEmpty) 'size',
        if (room.bedding.isEmpty) 'bedding',
        if (room.about.isEmpty) 'about',
        if (room.images.isEmpty) 'images',
      ];
      if (missing.isNotEmpty) {
        stderr.writeln('WARN ${resort.key}/$slug  missing: ${missing.join(', ')}');
        warnings++;
      }

      final paths = <String>[];
      for (final f in room.images) {
        final p = await _downloadImage(client, dir, f);
        if (p != null) paths.add(p);
      }

      imageCount += paths.length;
      roomCount++;
      stdout.writeln(
        'OK    ${resort.key}/$slug  "${room.name}"  size=${room.size}  '
            'images=${paths.length}  first=${room.images.isEmpty ? '-' : room.images.first}',
      );

      out.write(_roomCode(room, paths));
    }

    out
      ..writeln('  ];')
      ..writeln();
  }

  out.writeln('}');
  client.close();

  File(_out).writeAsStringSync(out.toString());
  stdout.writeln(
    '\nDone. rooms: $roomCount, image refs: $imageCount, warnings: $warnings',
  );
}