import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/widgets/asset_backdrop.dart';
import 'package:flutter/material.dart';

class HeroHeader extends StatelessWidget {
  const HeroHeader({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    this.onInquire,
  });

  final String image;
  final String title;
  final String subtitle;
  final VoidCallback? onInquire;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return SizedBox(
      height: 280,
      child: Stack(
        fit: StackFit.expand,
        children: [
          AssetBackdrop(image: image, topOpacity: 0.25, bottomOpacity: 0.55),
          Padding(
            padding: EdgeInsets.only(top: topPadding + 8),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(ImagesLink.logo, width: 72, height: 72),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: AppText.serif(size: 32, weight: FontWeight.w700, height: 1.15),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: AppText.sans(size: 14, weight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
          /*if (onInquire != null)
            Positioned(
              top: topPadding + 8,
              right: 16,
              child: GestureDetector(
                onTap: onInquire,
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
            ),*/
        ],
      ),
    );
  }
}