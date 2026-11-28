// Diamond Club Reserve er Dining (St. Regis ar Edition) web theke nea:
//  - dining list page theke restaurant nam, tagline, description, card image
//  - protita restaurant page theke about text, gallery image
//  - image download kore assets/images/reserve_dining/ e rakhe
//  - lib/data/reserve_dining_data.dart (RestaurantModel list) generate kore
//
// Run (project root theke):  fvm dart tool/fetch_reserve_dining.dart
// Ager download kora image skip hoy. WARN dekhale output ta amake pathao.
import 'dart:convert';
import 'dart:io';

const String _site = 'https://dcvacations.com';
const String _base =
    '$_site/offerings/passover-collection-2027/programs/diamond-club-reserve/resorts';
const String _imgBase = '$_site/_next/image?url=%2F_next%2Fstatic%2Fmedia%2F';
const String _dir = 'assets/images/reserve_dining';
const String _out = 'lib/data/reserve_dining_data.dart';

/// resort key -> generated getter nam
const Map<String, String> _getterNames = {
  'st-regis': 'stRegisDining',
  'edition': 'editionDining',
};

final RegExp _mediaRe = RegExp(
  r'static(?:%2F|/)media(?:%2F|/)([A-Za-z0-9_.\-]+?\.(?:webp|jpe?g|png))',
);

class _Resp {
  _Resp(this.bytes, this.mime);
  final List<int> bytes;
  final String mime;
}

class _Card {
  String slug = '';
  String name = '';
  String tagline = '';
  String description = '';
  String image = '';
}

class _Detail {
  String about = '';
  String dressCode = '';
  final List<String> extras = [];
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

/// Dining list page theke restaurant card gulo
List<_Card> _parseList(String rawHtml) {
  final html = _cleanHtml(rawHtml);
  final start = html.indexOf('The Diamond Club Dining Experience');
  if (start < 0) return [];

  final nextH2 = RegExp(r'<h2[\s>]')
      .allMatches(html)
      .where((m) => m.start > start)
      .toList();
  final end = nextH2.isEmpty ? html.length : nextH2.first.start;
  final section = html.substring(start, end);

  final linkRe = RegExp(
    r'<a\s[^>]*href="[^"]*/restaurants/([^"/?#]+)[^"]*"[^>]*>',
  );

  final cards = <_Card>[];
  var from = 0;
  for (final m in linkRe.allMatches(section)) {
    final region = section.substring(from, m.start);
    from = m.end;

    final slug = m.group(1)!;
    if (cards.any((c) => c.slug == slug)) continue;

    final h3s = RegExp(r'<h3[^>]*>([\s\S]*?)</h3>').allMatches(region).toList();
    if (h3s.isEmpty) continue;
    final h3 = h3s.last;

    final before = region.substring(0, h3.start);
    final after = region.substring(h3.end);

    final imgs = _mediaRe.allMatches(before).toList();
    final beforeLines = _lines(before);

    cards.add(
      _Card()
        ..slug = slug
        ..name = _text(h3.group(1)!)
        ..tagline = beforeLines.isEmpty ? '' : beforeLines.last
        ..description = _text(after)
        ..image = imgs.isEmpty ? '' : imgs.last.group(1)!,
    );
  }
  return cards;
}

/// Restaurant page theke about, dress code, gallery
_Detail _parseDetail(String rawHtml) {
  final html = _cleanHtml(rawHtml);
  final d = _Detail();

  final headings = RegExp(r'<h[23][^>]*>([\s\S]*?)</h[23]>')
      .allMatches(html)
      .map((m) => _text(m.group(1)!))
      .toSet();

  final sections = <String, List<String>>{};
  String? current;
  for (final l in _lines(html)) {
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
      d.about = e.value.join('\n\n');
    } else if (k.contains('gallery')) {
      continue;
    } else if (k.contains('dress')) {
      d.dressCode = e.value.join(', ');
    } else {
      d.extras.add('${e.key}: ${e.value.join(', ')}');
    }
  }

  // Header (h1 er age) er image = logo. Gallery theke bad dibo.
  final h1 = RegExp(r'<h1[^>]*>').firstMatch(html);
  final header = <String>{
    if (h1 != null)
      for (final m in _mediaRe.allMatches(html.substring(0, h1.start)))
        m.group(1)!,
  };

  final gm = RegExp(r'<h[23][^>]*>\s*Gallery\s*</h[23]>').firstMatch(html);
  if (gm != null) {
    for (final m in _mediaRe.allMatches(html.substring(gm.end))) {
      final f = m.group(1)!;
      if (header.contains(f) || f.toLowerCase().contains('logo')) continue;
      if (!d.gallery.contains(f)) d.gallery.add(f);
    }
  }
  return d;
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
    ..writeln('// GENERATED by tool/fetch_reserve_dining.dart. Hate edit korbe na.')
    ..writeln("import 'package:diamond_club/data/models/dining_models.dart';")
    ..writeln()
    ..writeln('class ReserveDiningData {')
    ..writeln('  ReserveDiningData._();')
    ..writeln();

  var warnings = 0;
  var count = 0;

  for (final resort in _getterNames.entries) {
    final listRes = await _get(client, Uri.parse('$_base/${resort.key}/dining'));
    if (listRes == null) {
      stderr.writeln('FAIL dining page ${resort.key}');
      warnings++;
      continue;
    }
    final cards = _parseList(utf8.decode(listRes.bytes, allowMalformed: true));
    if (cards.isEmpty) {
      stderr.writeln('WARN ${resort.key}: restaurant card paoa jay nai');
      warnings++;
    }

    out.writeln('  static List<RestaurantModel> get ${resort.value} => [');

    for (final c in cards) {
      final pageRes = await _get(
        client,
        Uri.parse('$_base/${resort.key}/restaurants/${c.slug}'),
      );
      final detail = pageRes == null
          ? _Detail()
          : _parseDetail(utf8.decode(pageRes.bytes, allowMalformed: true));
      if (pageRes == null) {
        stderr.writeln('WARN page ${resort.key}/${c.slug} khola jay nai');
        warnings++;
      }

      // Image: card image prothome, tarpor gallery
      final files = <String>[
        if (c.image.isNotEmpty) c.image,
        ...detail.gallery.where((f) => f != c.image),
      ];
      final paths = <String>[];
      for (final f in files) {
        final p = await _downloadImage(client, dir, f);
        if (p != null) paths.add(p);
      }

      final about = [
        if (detail.about.isNotEmpty) detail.about else c.description,
        ...detail.extras,
      ].where((s) => s.isNotEmpty).join('\n\n');

      final missing = <String>[
        if (c.name.isEmpty) 'name',
        if (about.isEmpty) 'about',
        if (paths.isEmpty) 'images',
      ];
      if (missing.isNotEmpty) {
        stderr.writeln('WARN ${resort.key}/${c.slug}  missing: ${missing.join(', ')}');
        warnings++;
      }

      stdout.writeln(
        'OK    ${resort.key}/${c.slug}  "${c.name}"  tagline="${c.tagline}"  '
            'images=${paths.length}  dress="${detail.dressCode}"  extras=${detail.extras.length}',
      );
      count++;

      out
        ..writeln('    RestaurantModel(')
        ..writeln('      name: ${_q(c.name)},')
        ..writeln('      cuisine: ${_q(c.tagline)},')
        ..writeln('      about: ${_q(about)},')
        ..writeln('      images: [');
      for (final p in paths) {
        out.writeln('        ${_q(p)},');
      }
      out
        ..writeln('      ],')
        ..writeln('      schedule: const <ScheduleRow>[],')
        ..writeln('      dressCode: ${_q(detail.dressCode)},')
        ..writeln('    ),');
    }

    out
      ..writeln('  ];')
      ..writeln();
  }

  out.writeln('}');
  client.close();

  File(_out).writeAsStringSync(out.toString());
  stdout.writeln('\nDone. restaurants: $count, warnings: $warnings');
}