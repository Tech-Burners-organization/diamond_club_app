import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Figma: 40x40, white 60%, radius 100, drop shadow (x0 y0 blur12, black 10%)
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? Get.back,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.6),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 12,
            ),
          ],
        ),
        child: const Icon(
          Icons.chevron_left,
          color: Color(0xFF2B2B2B),
          size: 28,
        ),
      ),
    );
  }
}