// Diamond Club Reserve er Pools & Beach (St. Regis ar Edition) web theke nea:
//  - resort page theke pool er list (tab link)
//  - protita pool page theke type, location, about, schedule, features, gallery
//  - image download kore assets/images/reserve_pools/ e rakhe
//  - lib/data/reserve_pools_data.dart (PoolModel list) generate kore
//
// Run (project root theke):  fvm dart tool/fetch_reserve_pools.dart
// Ager download kora image skip hoy. WARN dekhale output ta amake pathao.
import 'dart:convert';
import 'dart:io';

const String _site = 'https://dcvacations.com';
const String _base =
    '$_site/offerings/passover-collection-2027/programs/diamond-club-reserve/resorts';
const String _imgBase = '$_site/_next/image?url=%2F_next%2Fstatic%2Fmedia%2F';
const String _dir = 'assets/images/reserve_pools';
const String _out = 'lib/data/reserve_pools_data.dart';

/// resort key -> generated getter nam
const Map<String, String> _getterNames = {
  'st-regis': 'stRegisPools',
  'edition': 'editionPools',
};

final RegExp _mediaRe = RegExp(
  r'static(?:%2F|/)media(?:%2F|/)([A-Za-z0-9_.\-]+?\.(?:webp|jpe?g|png))',
);

const Set<String> _labels = {'Type', 'Hours', 'Location'};

class _Resp {
  _Resp(this.bytes, this.mime);
  final List<int> bytes;
  final String mime;
}

class _Link {
  _Link(this.slug, this.gridImage);
  final String slug;
  final String gridImage;
}

class _Pool {
  String name = '';
  String type = '';
  String hours = '';
  String location = '';
  String about = '';
  final List<String> schedule = [];
  final List<String> features = [];
  final List<String> gallery = [];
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

List<String> _lines(String htmlFragment) =>
    _decode(htmlFragment.replaceAll(RegExp(r'<[^>]+>'), '\n'))
        .split('\n')
        .map(_collapse)
        .where((l) => l.isNotEmpty)
        .toList();

String _cleanHtml(String html) => html
    .replaceAll(RegExp(r'<script[\s\S]*?</script>'), '')
    .replaceAll(RegExp(r'<style[\s\S]*?</style>'), '')
    .replaceAll(RegExp(r'<!--[\s\S]*?-->'), '');

List<String> _media(String html) {
  final out = <String>[];
  for (final m in _mediaRe.allMatches(html)) {
    final f = m.group(1)!;
    if (!out.contains(f)) out.add(f);
  }
  return out;
}

/// Resort page theke pool link + grid image
List<_Link> _discover(String rawHtml, String resort) {
  final html = _cleanHtml(rawHtml);
  final linkRe = RegExp('href="[^"]*/resorts/$resort/pools/([^"/?#]+)');

  String region = html;
  final h = RegExp(r'<h2[^>]*>\s*Pools\s*(?:&amp;|&)\s*Beach[\s\S]*?</h2>')
      .firstMatch(html);
  if (h != null) {
    final after = html.substring(h.end);
    final next = RegExp(r'<h2[\s>]').firstMatch(after);
    region = next == null ? after : after.substring(0, next.start);
  }

  final slugs = <String>[];
  for (final m in linkRe.allMatches(region)) {
    final s = m.group(1)!;
    if (!slugs.contains(s)) slugs.add(s);
  }
  final grid = h == null ? <String>[] : _media(region);

  return [
    for (var i = 0; i < slugs.length; i++)
      _Link(slugs[i], i < grid.length ? grid[i] : ''),
  ];
}

_Pool _parse(String rawHtml) {
  final html = _cleanHtml(rawHtml);
  final p = _Pool();

  final h1 = RegExp(r'<h1[^>]*>([\s\S]*?)</h1>').firstMatch(html);
  if (h1 != null) p.name = _text(h1.group(1)!);

  final headings = RegExp(r'<h[23][^>]*>([\s\S]*?)</h[23]>')
      .allMatches(html)
      .map((m) => _text(m.group(1)!))
      .toSet();

  final lines = _lines(html);

  // Type / Hours / Location
  for (var i = 0; i < lines.length - 1; i++) {
    final l = lines[i];
    if (!_labels.contains(l)) continue;
    final next = lines[i + 1];
    final value = _labels.contains(next) || headings.contains(next) ? '' : next;
    switch (l) {
      case 'Type':
        if (p.type.isEmpty) p.type = value;
      case 'Hours':
        if (p.hours.isEmpty) p.hours = value;
      case 'Location':
        if (p.location.isEmpty) p.location = value;
    }
  }

  // Sections
  final sections = <String, List<String>>{};
  String? current;
  for (final l in lines) {
    if (headings.contains(l)) {
      current = l;
      sections.putIfAbsent(l, () => []);
    } else if (current != null) {
      sections[current]!.add(l);
    }
  }

  for (final e in sections.entries) {
    final k = e.key.toLowerCase();
    if (e.value.isEmpty) continue;
    if (k.startsWith('about')) {
      p.about = e.value.join('\n\n');
    } else if (k.startsWith('schedule')) {
      p.schedule.addAll(e.value);
    } else if (k.startsWith('feature')) {
      p.features.addAll(e.value);
    }
  }

  // Gallery image: "Gallery" heading er pore
  final gm = RegExp(r'<h[23][^>]*>\s*Gallery\s*</h[23]>').firstMatch(html);
  if (gm != null) {
    for (final f in _media(html.substring(gm.end))) {
      if (f.toLowerCase().contains('logo')) continue;
      p.gallery.add(f);
    }
  }
  return p;
}

/// "All day" -> Daily / All day. "Mon-Sun: 9 AM-6 PM" -> Mon-Sun / 9 AM-6 PM
({String days, String hours}) _scheduleRow(String line) {
  final m = RegExp(r'^(.+?)\s*[:–—-]\s*(.+)$').firstMatch(line);
  if (m != null &&
      RegExp(r'(mon|tue|wed|thu|fri|sat|sun|daily|every|weekday|weekend)',
          caseSensitive: false)
          .hasMatch(m.group(1)!)) {
    return (days: m.group(1)!, hours: m.group(2)!);
  }
  return (days: 'Daily', hours: line);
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

Future<void> main() async {
  final dir = Directory(_dir)..createSync(recursive: true);
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 20);

  final out = StringBuffer()
    ..writeln('// GENERATED by tool/fetch_reserve_pools.dart. Hate edit korbe na.')
    ..writeln("import 'package:diamond_club/data/models/amenity_models.dart';")
    ..writeln("import 'package:diamond_club/data/models/dining_models.dart';")
    ..writeln()
    ..writeln('class ReservePoolsData {')
    ..writeln('  ReservePoolsData._();')
    ..writeln();

  var warnings = 0;
  var count = 0;

  for (final resort in _getterNames.entries) {
    final resortRes = await _get(client, Uri.parse('$_base/${resort.key}'));
    if (resortRes == null) {
      stderr.writeln('FAIL resort page ${resort.key}');
      warnings++;
      continue;
    }
    final links = _discover(
      utf8.decode(resortRes.bytes, allowMalformed: true),
      resort.key,
    );
    if (links.isEmpty) {
      stderr.writeln('WARN ${resort.key}: pool link paoa jay nai');
      warnings++;
    }

    out.writeln('  static List<PoolModel> get ${resort.value} => [');

    for (final link in links) {
      final pageRes = await _get(
        client,
        Uri.parse('$_base/${resort.key}/pools/${link.slug}'),
      );
      if (pageRes == null) {
        stderr.writeln('WARN page ${resort.key}/${link.slug} khola jay nai');
        warnings++;
        continue;
      }
      final pool = _parse(utf8.decode(pageRes.bytes, allowMalformed: true));

      // Image: gallery, na thakle resort page er grid image
      final files = <String>[
        ...pool.gallery,
        if (pool.gallery.isEmpty && link.gridImage.isNotEmpty) link.gridImage,
      ];
      final paths = <String>[];
      for (final f in files) {
        final p = await _downloadImage(client, dir, f);
        if (p != null) paths.add(p);
      }

      final about = [
        pool.about,
        if (pool.features.isNotEmpty)
          'Features:\n${pool.features.map((f) => '• $f').join('\n')}',
      ].where((s) => s.isNotEmpty).join('\n\n');

      final scheduleLines = pool.schedule.isNotEmpty
          ? pool.schedule
          : [if (pool.hours.isNotEmpty) pool.hours];

      final missing = <String>[
        if (pool.name.isEmpty) 'name',
        if (pool.type.isEmpty) 'type',
        if (pool.about.isEmpty) 'about',
        if (paths.isEmpty) 'images',
      ];
      if (missing.isNotEmpty) {
        stderr.writeln(
          'WARN ${resort.key}/${link.slug}  missing: ${missing.join(', ')}',
        );
        warnings++;
      }

      stdout.writeln(
        'OK    ${resort.key}/${link.slug}  "${pool.name}"  type="${pool.type}"  '
            'location="${pool.location}"  schedule=${scheduleLines.length}  '
            'features=${pool.features.length}  images=${paths.length}',
      );
      count++;

      out
        ..writeln('    PoolModel(')
        ..writeln('      name: ${_q(pool.name)},')
        ..writeln('      location: ${_q(pool.type)},')
        ..writeln(
          '      locationDetail: ${_q(pool.location.isEmpty ? pool.type : pool.location)},',
        )
        ..writeln('      about: ${_q(about)},')
        ..writeln('      images: [');
      for (final p in paths) {
        out.writeln('        ${_q(p)},');
      }
      out.writeln('      ],');
      out.writeln('      schedule: [');
      for (final l in scheduleLines) {
        final r = _scheduleRow(l);
        out.writeln(
          '        ScheduleRow(days: ${_q(r.days)}, hours: ${_q(r.hours)}),',
        );
      }
      out
        ..writeln('      ],')
        ..writeln('    ),');
    }

    out
      ..writeln('  ];')
      ..writeln();
  }

  out.writeln('}');
  client.close();

  File(_out).writeAsStringSync(out.toString());
  stdout.writeln('\nDone. pools: $count, warnings: $warnings');
}