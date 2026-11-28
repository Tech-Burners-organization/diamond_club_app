import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InfoContent {
  const InfoContent({
    required this.title,
    required this.image,
    required this.paragraphs,
    this.eyebrow,
    this.subtitle,
    this.bodyTitle,
    this.imageHeight = 220,
  });

  final String? eyebrow;
  final String title;
  final String? subtitle;

  /// Asset path (CasaNizucImages.xxx)
  final String image;
  final String? bodyTitle;
  final List<String> paragraphs;
  final double imageHeight;
}

/// Web er modal er moto popup: header, image, text, Close button
class InfoModal extends StatelessWidget {
  const InfoModal({super.key, required this.content});

  final InfoContent content;

  static Future<void> show(InfoContent content) {
    return Get.dialog(
      InfoModal(content: content),
      barrierColor: Colors.black54,
    );
  }

  static const Color _gold = Color(0xFFB8935A);
  static const Color _goldLight = Color(0xFFE2B866);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Container(
            color: Colors.white,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _header(),
                const Divider(height: 1, color: DcColors.divider),
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                    child: _body(),
                  ),
                ),
                _footer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFFCF5), Colors.white],
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 12, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (content.eyebrow != null) ...[
                  Text(
                    content.eyebrow!,
                    style: AppText.sans(size: 11.5, color: DcColors.textDark),
                  ),
                  const SizedBox(height: 6),
                ],
                Text(
                  content.title,
                  style: AppText.serif(
                    size: 20,
                    weight: FontWeight.w500,
                    color: DcColors.textDark,
                    height: 1.2,
                  ),
                ),
                if (content.subtitle != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    content.subtitle!,
                    style: AppText.sans(
                      size: 12.5,
                      color: DcColors.textDark,
                      height: 1.35,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          InkWell(
            customBorder: const CircleBorder(),
            onTap: Get.back,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black12),
              ),
              child: const Icon(Icons.close, size: 16, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  Widget _body() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            content.image,
            height: content.imageHeight,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stack) => Container(
              height: content.imageHeight,
              color: const Color(0xFFF7F4EF),
              alignment: Alignment.center,
              child: const Icon(
                Icons.image_not_supported_outlined,
                color: Colors.black26,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (content.bodyTitle != null) ...[
          Text(
            content.bodyTitle!,
            style: AppText.serif(
              size: 18,
              weight: FontWeight.w500,
              color: DcColors.textDark,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 10),
        ],
        for (final p in content.paragraphs)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              p,
              style: AppText.sans(
                size: 13,
                color: DcColors.textDark,
                height: 1.55,
              ),
            ),
          ),
      ],
    );
  }

  Widget _footer() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
      child: Align(
        alignment: Alignment.centerRight,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: Get.back,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 11),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(colors: [_goldLight, _gold]),
              boxShadow: [
                BoxShadow(
                  color: _gold.withValues(alpha: 0.35),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Text(
              'Close',
              style: AppText.sans(size: 12, weight: FontWeight.w700, color: Colors.black),
            ),
          ),
        ),
      ),
    );
  }
}