import 'package:diamond_club/config/app_colors.dart';
import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/feature/weddings/weddings_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

const Color _gold = Color(0xFFB8935A);
const Color _softBg = Color(0xFFF7F4EF);
const Color _ink = Color(0xFF111111);

class WeddingsScreen extends StatelessWidget {
  const WeddingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: ListView(
          padding: EdgeInsets.zero,
          children: const [
            _Hero(),
            _Overview(),
            _VenuesSection(),
            _CulinarySection(),
            _RoomsSection(),
            _CapacitySection(),
            _GallerySection(),
            _LocationSection(),
            _IncludesSection(),
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shared helpers
// ---------------------------------------------------------------------------

TextStyle _sans({
  double size = 14,
  FontWeight weight = FontWeight.w400,
  Color color = AppColors.textDark,
  double? height,
}) =>
    AppText.sans(size: size, weight: weight, height: height).copyWith(color: color);

TextStyle _serif({
  double size = 24,
  FontWeight weight = FontWeight.w700,
  Color color = AppColors.textDark,
  double? height,
}) =>
    AppText.serif(size: size, weight: weight, height: height).copyWith(color: color);

class _NetImage extends StatelessWidget {
  const _NetImage(this.url, {this.height, this.width, this.fit = BoxFit.cover});

  final String url;
  final double? height;
  final double? width;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      height: height,
      width: width,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          height: height,
          width: width,
          color: _softBg,
          alignment: Alignment.center,
          child: const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2, color: _gold),
          ),
        );
      },
      errorBuilder: (context, error, stack) => Container(
        height: height,
        width: width,
        color: _softBg,
        alignment: Alignment.center,
        child: const Icon(Icons.image_not_supported_outlined, color: Colors.black26),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: _serif(size: 26, height: 1.15)),
          if (subtitle != null) ...[
            const SizedBox(height: 8),
            Text(
              subtitle!,
              style: _sans(size: 14, color: Colors.black54, height: 1.5),
            ),
          ],
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: _softBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _gold.withValues(alpha: 0.4)),
      ),
      child: Text(text, style: _sans(size: 12, weight: FontWeight.w600)),
    );
  }
}

/// Filter / tab pill (selected = black)
class _TabPill extends StatelessWidget {
  const _TabPill({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? _ink : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? _ink : Colors.black26),
        ),
        child: Text(
          label,
          style: _sans(
            size: 12,
            weight: FontWeight.w600,
            color: selected ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }
}

class _DotBullet extends StatelessWidget {
  const _DotBullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Container(
              width: 5,
              height: 5,
              decoration: const BoxDecoration(color: _gold, shape: BoxShape.circle),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: _sans(size: 12.5, color: Colors.black87, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckBullet extends StatelessWidget {
  const _CheckBullet(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(Icons.check, size: 14, color: _gold),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: _sans(size: 13, color: Colors.black87, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImagePill extends StatelessWidget {
  const _ImagePill(this.text, {this.dark = true, this.dot = false});

  final String text;
  final bool dark;
  final bool dot;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: dark ? Colors.black.withValues(alpha: 0.68) : const Color(0xFFF6E7C9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot) ...[
            Container(
              width: 5,
              height: 5,
              decoration: const BoxDecoration(color: _gold, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
          ],
          Text(
            text,
            style: _sans(
              size: 10.5,
              weight: FontWeight.w700,
              color: dark ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Hero
// ---------------------------------------------------------------------------

class _Hero extends StatelessWidget {
  const _Hero();

  Future<void> _openBrochure() async {
    final ok = await launchUrl(
      Uri.parse(WeddingsData.brochureUrl),
      mode: LaunchMode.externalApplication,
    );
    if (!ok) {
      Get.closeAllSnackbars();
      Get.snackbar('Oops', 'Could not open the brochure.',
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 380,
      child: Stack(
        fit: StackFit.expand,
        children: [
          _NetImage(WeddingsData.hero),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.35),
                  Colors.black.withValues(alpha: 0.15),
                  Colors.black.withValues(alpha: 0.85),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Align(
                alignment: Alignment.topLeft,
                child: Material(
                  color: Colors.black.withValues(alpha: 0.35),
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: Get.back,
                    child: const Padding(
                      padding: EdgeInsets.all(10),
                      child: Icon(Icons.arrow_back, color: Colors.white, size: 22),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CASA NIZUC · TRIBUTE PORTFOLIO RESORT · CANCÚN',
                  style: _sans(
                    size: 11,
                    weight: FontWeight.w600,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Weddings & Destination Events',
                  style: _serif(size: 30, color: Colors.white, height: 1.1),
                ),
                const SizedBox(height: 8),
                Text(
                  'Extraordinary celebrations designed and produced by our expert team.',
                  style: _sans(size: 14, color: Colors.white, height: 1.4),
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: _openBrochure,
                  icon: const Icon(Icons.picture_as_pdf_outlined, size: 18),
                  label: const Text('Brochure'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white70),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Overview
// ---------------------------------------------------------------------------

class _Overview extends StatelessWidget {
  const _Overview();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 32, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'WHERE YOUR FOREVER BEGINS',
                style: _sans(size: 11, weight: FontWeight.w700, color: _gold),
              ),
              const SizedBox(height: 8),
              Text('Your Dreamiest I Do', style: _serif(size: 28, height: 1.15)),
              const SizedBox(height: 14),
              Text(
                '“${WeddingsData.introQuote}”',
                style: _serif(
                  size: 16,
                  weight: FontWeight.w500,
                  color: Colors.black87,
                  height: 1.55,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                WeddingsData.introBody,
                style: _sans(size: 14, color: Colors.black54, height: 1.6),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: _NetImage(WeddingsData.lobby, height: 200, width: double.infinity),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'THE 23RD-FLOOR OCEANFRONT WELCOME',
                style: _sans(size: 11, weight: FontWeight.w700, color: _gold),
              ),
              const SizedBox(height: 6),
              Text('Welcome Home to Casa Nizuc', style: _serif(size: 20)),
              const SizedBox(height: 8),
              Text(
                WeddingsData.welcomeBody,
                style: _sans(size: 14, color: Colors.black54, height: 1.6),
              ),
              const SizedBox(height: 16),
              ...WeddingsData.highlights.indexed.map(
                    (e) => _HighlightRow(
                  index: e.$1 + 1,
                  title: e.$2.$1,
                  body: e.$2.$2,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HighlightRow extends StatelessWidget {
  const _HighlightRow({required this.index, required this.title, required this.body});

  final int index;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: _gold),
            ),
            child: Text(
              '$index',
              style: _sans(size: 13, weight: FontWeight.w700, color: _gold),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: _sans(size: 15, weight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(
                  body,
                  style: _sans(size: 13, color: Colors.black54, height: 1.45),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Venues (with filter chips)
// ---------------------------------------------------------------------------

class _VenuesSection extends StatefulWidget {
  const _VenuesSection();

  @override
  State<_VenuesSection> createState() => _VenuesSectionState();
}

class _VenuesSectionState extends State<_VenuesSection> {
  String _selected = WeddingsData.filterAll;

  @override
  Widget build(BuildContext context) {
    final venues = WeddingsData.venues
        .where((v) =>
    _selected == WeddingsData.filterAll || v.categories.contains(_selected))
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(
          title: 'Curated Event Venues',
          subtitle:
          'From the rooftop Weddings Ceremony Sanctuary to the Grand Ballroom and Sky Court, the spaces of Casa Nizuc for every stage of your destination event.',
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: WeddingsData.venueFilters
                .map(
                  (f) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: _TabPill(
                  label: f,
                  selected: f == _selected,
                  onTap: () => setState(() => _selected = f),
                ),
              ),
            )
                .toList(),
          ),
        ),
        const SizedBox(height: 18),
        ...venues.map((v) => _VenueCard(venue: v)),
      ],
    );
  }
}

class _VenueCard extends StatelessWidget {
  const _VenueCard({required this.venue});

  final WeddingVenue venue;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _gold.withValues(alpha: 0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 230,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _NetImage(venue.image),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.78),
                          ],
                          stops: const [0.4, 1],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 12,
                      top: 12,
                      child: _ImagePill(venue.level.toUpperCase(), dot: true),
                    ),
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 14,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            venue.name,
                            style: _serif(size: 22, color: Colors.white, height: 1.1),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            venue.tagline,
                            style: _sans(size: 12.5, color: Colors.white).copyWith(
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _Chip('Area: ${venue.area}'),
                        if (venue.cocktail != null) _Chip('Cocktail: ${venue.cocktail} guests'),
                        if (venue.banquet != null) _Chip('Banquet: ${venue.banquet} guests'),
                        if (venue.theater != null) _Chip('Theater: ${venue.theater} seats'),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Divider(height: 1, color: Colors.black12),
                    const SizedBox(height: 14),
                    Text(
                      venue.description,
                      style: _sans(size: 13.5, color: Colors.black54, height: 1.55),
                    ),
                    const SizedBox(height: 12),
                    ...venue.highlights.map(_CheckBullet.new),
                    const SizedBox(height: 8),
                    Text(
                      'IDEAL FOR:',
                      style: _sans(size: 10.5, weight: FontWeight.w700, color: Colors.black45),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: venue.idealFor
                          .map(
                            (t) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: _softBg,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.black12),
                          ),
                          child: Text(t, style: _sans(size: 11.5)),
                        ),
                      )
                          .toList(),
                    ),
                    const SizedBox(height: 14),
                    const Divider(height: 1, color: Colors.black12),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            venue.tagline,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: _serif(
                              size: 12,
                              weight: FontWeight.w400,
                              color: _gold,
                            ).copyWith(fontStyle: FontStyle.italic),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          venue.levelShort,
                          style: _sans(size: 12, color: Colors.black45),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Culinary & Kosher
// ---------------------------------------------------------------------------

class _CulinarySection extends StatelessWidget {
  const _CulinarySection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: _softBg,
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionHeader(
            title: 'Culinary Artistry & Mixology',
            subtitle:
            'Dedicated premium dining venues featuring certified Glatt Kosher (Beit Yosef) specialties and Chalav Yisroel options with a kosher dining program.',
          ),
          const _CulinaryHeroCard(),
          const SizedBox(height: 20),
          ...WeddingsData.dining.map((d) => _DiningCard(venue: d)),
        ],
      ),
    );
  }
}

class _CulinaryHeroCard extends StatelessWidget {
  const _CulinaryHeroCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1B1917),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.18),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'AN UNCOMPROMISING GASTRONOMIC JOURNEY',
              style: _sans(size: 10.5, weight: FontWeight.w700, color: const Color(0xFFE2B866)),
            ),
            const SizedBox(height: 10),
            Text(
              'Gourmet Innovation Meets Strict Kosher Tradition',
              style: _serif(size: 22, weight: FontWeight.w500, color: Colors.white, height: 1.2),
            ),
            const SizedBox(height: 12),
            Text(
              WeddingsData.culinaryLead,
              style: _sans(size: 13.5, weight: FontWeight.w600, color: Colors.white, height: 1.55),
            ),
            const SizedBox(height: 10),
            Text(
              WeddingsData.culinaryIntro,
              style: _sans(size: 13, color: Colors.white70, height: 1.55),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2B866).withValues(alpha: 0.45)),
                color: Colors.white.withValues(alpha: 0.04),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Color(0xFFE2B866),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      WeddingsData.beverageCallout,
                      style: _sans(
                        size: 12.5,
                        weight: FontWeight.w600,
                        color: Colors.white,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: _NetImage(WeddingsData.culinaryFire, height: 210, width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }
}

class _DiningCard extends StatelessWidget {
  const _DiningCard({required this.venue});

  final DiningVenue venue;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _gold.withValues(alpha: 0.25)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 180,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _NetImage(venue.image),
                    Positioned(
                      left: 10,
                      top: 10,
                      child: _ImagePill(venue.certification.toUpperCase()),
                    ),
                    Positioned(
                      right: 10,
                      bottom: 10,
                      child: _ImagePill(venue.location),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      venue.kind.toUpperCase(),
                      style: _sans(size: 10, weight: FontWeight.w700, color: _gold),
                    ),
                    const SizedBox(height: 6),
                    Text(venue.name, style: _serif(size: 20, weight: FontWeight.w500, height: 1.15)),
                    const SizedBox(height: 8),
                    Text(
                      venue.description,
                      style: _sans(size: 13, color: Colors.black54, height: 1.5),
                    ),
                    const SizedBox(height: 12),
                    const Divider(height: 1, color: Colors.black12),
                    const SizedBox(height: 12),
                    ...venue.bullets.map(_DotBullet.new),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Rooms (Sanctuaries)
// ---------------------------------------------------------------------------

class _RoomsSection extends StatelessWidget {
  const _RoomsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(
          title: 'Your Sanctuary',
          subtitle:
          'Captivating design, tactile organic textures, and guaranteed views of either the open azure Caribbean ocean or the golden sunsets over Nichupté Lagoon.',
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.white, Color(0xFFFBF6EE)],
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _gold.withValues(alpha: 0.35)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'RESORT LIVING',
                  style: _sans(size: 10.5, weight: FontWeight.w700, color: _gold),
                ),
                const SizedBox(height: 8),
                Text(
                  'Restful Luxury for Wedding Couples & Guests',
                  style: _serif(size: 21, weight: FontWeight.w500, height: 1.2),
                ),
                const SizedBox(height: 10),
                Text(
                  WeddingsData.roomsLead,
                  style: _sans(size: 13.5, color: Colors.black87, height: 1.55),
                ),
                const SizedBox(height: 10),
                Text(
                  WeddingsData.roomsBody,
                  style: _sans(size: 12.5, color: Colors.black54, height: 1.55)
                      .copyWith(fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: _NetImage(WeddingsData.roomsHeader, height: 190, width: double.infinity),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        ...WeddingsData.rooms.map((r) => _RoomCard(room: r)),
      ],
    );
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard({required this.room});

  final RoomType room;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _gold.withValues(alpha: 0.3)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 200,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _NetImage(room.image),
                    if (room.units != null)
                      Positioned(
                        left: 12,
                        top: 12,
                        child: _ImagePill(room.units!.toUpperCase(), dot: true),
                      ),
                    if (room.sqFt != null)
                      Positioned(
                        right: 12,
                        top: 12,
                        child: _ImagePill(room.sqFt!, dark: false),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(room.name, style: _serif(size: 20, weight: FontWeight.w500, height: 1.15)),
                    const SizedBox(height: 8),
                    Text(
                      room.description,
                      style: _sans(size: 13, color: Colors.black54, height: 1.5),
                    ),
                    const SizedBox(height: 12),
                    ...room.features.map(_DotBullet.new),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Capacities (3 tabs)
// ---------------------------------------------------------------------------

class _CapacitySection extends StatefulWidget {
  const _CapacitySection();

  @override
  State<_CapacitySection> createState() => _CapacitySectionState();
}

class _CapacitySectionState extends State<_CapacitySection> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: _softBg,
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionHeader(
            title: 'Capacities & Spatial Layout',
            subtitle:
            'Detailed square footage, seating capacities, and architectural floor plans from the official Casa Nizuc presentation.',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: WeddingsData.capacityTabs.indexed
                  .map(
                    (e) => _TabPill(
                  label: e.$2,
                  selected: e.$1 == _tab,
                  onTap: () => setState(() => _tab = e.$1),
                ),
              )
                  .toList(),
            ),
          ),
          const SizedBox(height: 18),
          if (_tab == 0) const _CapacityTable(),
          if (_tab == 1) const _FloorMap(),
          if (_tab == 2) const _DirectoryList(),
        ],
      ),
    );
  }
}

class _CapacityTable extends StatelessWidget {
  const _CapacityTable();

  @override
  Widget build(BuildContext context) {
    final head = _sans(size: 12, weight: FontWeight.w700, color: Colors.white);

    DataColumn col(String t) => DataColumn(label: Text(t, style: head));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: WidgetStateProperty.all(const Color(0xFF1A1A1A)),
                headingRowHeight: 44,
                dataRowMinHeight: 40,
                dataRowMaxHeight: 44,
                columnSpacing: 18,
                horizontalMargin: 14,
                border: const TableBorder(
                  horizontalInside: BorderSide(color: Colors.black12),
                ),
                columns: [
                  col('Space / Venue'),
                  col('Level'),
                  col('Sq. Ft.'),
                  col('Theater'),
                  col('School'),
                  col('U-Form'),
                  col('Cocktail'),
                  col('Banquet'),
                ],
                rows: WeddingsData.capacities.map((r) {
                  final style = _sans(
                    size: 12.5,
                    weight: r.isSub ? FontWeight.w400 : FontWeight.w600,
                  );
                  return DataRow(
                    color: WidgetStateProperty.all(Colors.white),
                    cells: [
                      DataCell(Text(r.isSub ? '•  ${r.space}' : r.space, style: style)),
                      DataCell(Text(r.level, style: style)),
                      DataCell(Text(r.sqFt, style: style)),
                      DataCell(Text(r.theater, style: style)),
                      DataCell(Text(r.school, style: style)),
                      DataCell(Text(r.uForm, style: style)),
                      DataCell(Text(r.cocktail, style: style)),
                      DataCell(Text(r.banquet, style: style)),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
          child: Text(
            'Grand Ballroom (4,951 sq. ft.) is divisible into Paloma (2,476 sq. ft.) and Cuco (2,476 sq. ft.). Source: Official Casa Nizuc presentation capacity matrix.',
            style: _sans(size: 11.5, color: Colors.black45, height: 1.4),
          ),
        ),
      ],
    );
  }
}

class _FloorMap extends StatelessWidget {
  const _FloorMap();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: AspectRatio(
                aspectRatio: 1.66,
                child: Container(
                  color: _softBg,
                  child: InteractiveViewer(
                    minScale: 1,
                    maxScale: 4,
                    child: Image.asset(
                      ImagesLink.weddingsFloorMap,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            'Floor map image missing.\nAdd ${ImagesLink.weddingsFloorMap}',
                            textAlign: TextAlign.center,
                            style: _sans(size: 12, color: Colors.black45),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Pinch to zoom',
              style: _sans(size: 11, color: Colors.black38),
            ),
            const SizedBox(height: 10),
            const Divider(height: 1, color: Colors.black12),
            const SizedBox(height: 12),
            Wrap(
              spacing: 18,
              runSpacing: 10,
              children: WeddingsData.floorLegend
                  .map(
                    (l) => Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: Color(l.$1),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(l.$2, style: _sans(size: 12, color: Colors.black87)),
                  ],
                ),
              )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _DirectoryList extends StatelessWidget {
  const _DirectoryList();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: WeddingsData.directory
            .map(
              (d) => Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _gold.withValues(alpha: 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFE9CE9A), Color(0xFFC9A263)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        d.level,
                        style: _sans(size: 10.5, weight: FontWeight.w800, color: _ink),
                      ),
                    ),
                    const Spacer(),
                    Text('Floor Level', style: _sans(size: 11, color: Colors.black38)),
                  ],
                ),
                const SizedBox(height: 12),
                Text(d.title, style: _serif(size: 18, weight: FontWeight.w500, height: 1.2)),
                const SizedBox(height: 6),
                Text(
                  d.description,
                  style: _sans(size: 13, color: Colors.black54, height: 1.5),
                ),
                const SizedBox(height: 12),
                const Divider(height: 1, color: Colors.black12),
                const SizedBox(height: 12),
                ...d.bullets.map(_DotBullet.new),
              ],
            ),
          ),
        )
            .toList(),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Gallery
// ---------------------------------------------------------------------------

class _GallerySection extends StatelessWidget {
  const _GallerySection();

  void _open(BuildContext context, int index) {
    showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (_) => _GalleryViewer(images: WeddingsData.gallery, initial: index),
    );
  }

  @override
  Widget build(BuildContext context) {
    final images = WeddingsData.gallery;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(
          title: 'Celebration Gallery',
          subtitle:
          'Glimpses of weddings, celebrations, backdrops, and resort sanctuaries at Casa Nizuc Cancún.',
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: images.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.2,
            ),
            itemBuilder: (context, i) => GestureDetector(
              onTap: () => _open(context, i),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: _NetImage(images[i]),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _GalleryViewer extends StatelessWidget {
  const _GalleryViewer({required this.images, required this.initial});

  final List<String> images;
  final int initial;

  @override
  Widget build(BuildContext context) {
    return Dialog.fullscreen(
      backgroundColor: Colors.transparent,
      child: Stack(
        children: [
          PageView.builder(
            controller: PageController(initialPage: initial),
            itemCount: images.length,
            itemBuilder: (_, i) => InteractiveViewer(
              child: Center(child: _NetImage(images[i], fit: BoxFit.contain)),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Location
// ---------------------------------------------------------------------------

class _LocationSection extends StatelessWidget {
  const _LocationSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(
          title: 'Location & Arrival',
          subtitle:
          'Nestled at the tranquil southern gateway of the Cancún Hotel Zone, offering seclusion between the Caribbean Sea and Nichupté Lagoon just 8 minutes from the airport.',
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'PRIVILEGED GEOGRAPHY',
                style: _sans(size: 11, weight: FontWeight.w700, color: _gold),
              ),
              const SizedBox(height: 6),
              Text('Between Ocean & Lagoon', style: _serif(size: 20)),
              const SizedBox(height: 8),
              Text(
                'Located at ${WeddingsData.address}, Casa Nizuc enjoys one of the most exclusive settings in the Mexican Caribbean.',
                style: _sans(size: 14, color: Colors.black54, height: 1.6),
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: WeddingsData.distances
                    .map(
                      (d) => Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _softBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(d.$1, style: _serif(size: 20, color: _gold)),
                          const SizedBox(height: 4),
                          Text(
                            d.$2,
                            style: _sans(size: 11.5, color: Colors.black54, height: 1.3),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
                    .toList(),
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: _NetImage(WeddingsData.map, width: double.infinity, fit: BoxFit.fitWidth),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// What Your Celebration Includes
// ---------------------------------------------------------------------------

class _IncludesSection extends StatelessWidget {
  const _IncludesSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(
          title: 'What Your Celebration Includes',
          subtitle:
          'Extraordinary celebrations designed and produced by our expert team, with the kosher dining program and the venues of Casa Nizuc.',
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: WeddingsData.includes.indexed
                .map(
                  (e) => Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.black12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '0${e.$1 + 1}',
                      style: _serif(size: 22, color: _gold),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            e.$2.$1,
                            style: _sans(size: 15, weight: FontWeight.w700),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            e.$2.$2,
                            style: _sans(size: 13, color: Colors.black54, height: 1.45),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
                .toList(),
          ),
        ),
      ],
    );
  }
}