import 'package:diamond_club/config/dc_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// White circle, shadow (Entertainment/Scholars/Attractions details er X button)
class AppCloseButton extends StatelessWidget {
  const AppCloseButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? Get.back,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 12,
            ),
          ],
        ),
        child: const Icon(Icons.close, size: 20, color: DcColors.textDark),
      ),
    );
  }
}