import 'package:diamond_club/config/app_colors.dart';
import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/content_models.dart';
import 'package:diamond_club/feature/explore/explore_controller.dart';
import 'package:diamond_club/widgets/asset_backdrop.dart';
import 'package:diamond_club/widgets/hero_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class ExploreScreen extends GetView<ExploreController> {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: ListView(
          padding: EdgeInsets.zero,
          children: [
            HeroHeader(
              image: ImagesLink.exploreHero,
              title: 'Luxury Kosher\nHospitality Worldwide',
              subtitle: 'Vacations. Passover. Weddings. Events.',
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
              child: Text(
                'Explore Our Services',
                style: AppText.sans(
                  size: 20,
                  weight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
            ),
            ...controller.services.map(
                  (s) => _ServiceCard(
                service: s,
                onTap: () => controller.onServiceTap(s),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.service, required this.onTap});

  final ServiceModel service;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gradientOnly = service.bottomGradientOnly;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: GestureDetector(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            height: 220,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // gradientOnly hole pura image e overlay thakbe na
                AssetBackdrop(
                  image: service.image,
                  topOpacity: gradientOnly ? 0 : 0.2,
                  bottomOpacity: gradientOnly ? 0 : 0.6,
                ),
                if (gradientOnly)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: _bottomStrip(),
                  )
                else
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: _buildContent(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Figma: padding 12, gap 4, black gradient 0% -> 80% -> 88% opacity
  Widget _bottomStrip() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withValues(alpha: 0.0),
            Colors.black.withValues(alpha: 0.8),
            Colors.black.withValues(alpha: 0.88),
          ],
        ),
      ),
      child: _texts(CrossAxisAlignment.start, TextAlign.start),
    );
  }

  Widget _buildContent() {
    if (service.leftAligned) {
      return Align(
        alignment: Alignment.bottomLeft,
        child: _texts(CrossAxisAlignment.start, TextAlign.start),
      );
    }

    if (service.bottomCentered) {
      return Align(
        alignment: Alignment.bottomCenter,
        child: _texts(CrossAxisAlignment.center, TextAlign.center),
      );
    }

    return Center(
      child: _texts(CrossAxisAlignment.center, TextAlign.center),
    );
  }

  Widget _texts(CrossAxisAlignment cross, TextAlign align) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: cross,
      children: [
        if (service.showLogo) ...[
          Image.asset(ImagesLink.logo, width: 72, height: 72),
          const SizedBox(height: 12),
        ],
        if (service.title.isNotEmpty)
          Text(
            service.title,
            textAlign: align,
            style: AppText.serif(size: 24, weight: FontWeight.w700, height: 1.1),
          ),
        const SizedBox(height: 4),
        Text(
          service.subtitle,
          textAlign: align,
          style: AppText.sans(size: 14, height: 1.3),
        ),
      ],
    );
  }
}