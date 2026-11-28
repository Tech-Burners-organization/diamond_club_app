import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:diamond_club/widgets/app_back_button.dart';
import 'package:diamond_club/widgets/asset_backdrop.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Back button + Inquire pill
/// newBackButton: true hole Figma r notun back button (40x40, white 60%, shadow),
/// false hole ager dark grey circle
class DetailsTopBar extends StatelessWidget {
  const DetailsTopBar({super.key, this.newBackButton = false});

  final bool newBackButton;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 16, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          newBackButton ? const AppBackButton() : _oldBackButton(),
          GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.INQUIRYSCREEN),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.50),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Inquire',
                style: AppText.sans(size: 16, weight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _oldBackButton() {
    return GestureDetector(
      onTap: Get.back,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.50),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.chevron_left, color: Colors.white, size: 22),
      ),
    );
  }
}

/// Niche rounded hero image, upore TopBar, niche [child]
class DetailsHero extends StatelessWidget {
  const DetailsHero({
    super.key,
    required this.image,
    required this.child,
    this.height = 230,
    this.alignment = Alignment.bottomLeft,
    this.newBackButton = false,
  });

  final String image;
  final Widget child;
  final double height;
  final Alignment alignment;
  final bool newBackButton;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return SizedBox(
      height: height + topPadding,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AssetBackdrop(image: image, topOpacity: 0.15, bottomOpacity: 0.65),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                bottom: false,
                child: DetailsTopBar(newBackButton: newBackButton),
              ),
            ),
            Align(
              alignment: alignment,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Image card, label niche-bame.
/// aspectRatio dile (width / height) card er height width onujayi scale kore,
/// na dile fixed [height] use hoy.
class ImageTileCard extends StatelessWidget {
  const ImageTileCard({
    super.key,
    required this.image,
    required this.label,
    required this.onTap,
    this.height = 96,
    this.aspectRatio,
  });

  final String image;
  final String label;
  final VoidCallback onTap;
  final double height;
  final double? aspectRatio;

  @override
  Widget build(BuildContext context) {
    final content = Stack(
      fit: StackFit.expand,
      children: [
        // overlay shudhu niche er text er dike, jate upor er logo bright thake
        AssetBackdrop(
          image: image,
          topOpacity: 0.0,
          bottomOpacity: 0.75,
          gradientStart: 0.4,
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Text(
              label,
              style: AppText.sans(size: 13, weight: FontWeight.w500),
            ),
          ),
        ),
      ],
    );

    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: aspectRatio != null
            ? AspectRatio(aspectRatio: aspectRatio!, child: content)
            : SizedBox(
          height: height,
          width: double.infinity,
          child: content,
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 10),
      child: Text(
        text,
        style: AppText.sans(
          size: 16,
          weight: FontWeight.w700,
          color: DcColors.textDark,
        ),
      ),
    );
  }
}