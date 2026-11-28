import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/feature/kids_program/kids_controllers.dart';
import 'package:diamond_club/widgets/info_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class KidsProgramScreen extends GetView<KidsProgramController> {
  const KidsProgramScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = controller.items;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 20, 0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: Get.back,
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
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                  children: [
                    Text(
                      'Kids Program',
                      style: AppText.sans(
                        size: 24,
                        weight: FontWeight.w500,
                        color: DcColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    for (int i = 0; i < items.length; i++)
                      InfoRow(
                        image: items[i].thumbnail,
                        title: items[i].title,
                        description: items[i].summary,
                        showDivider: i != items.length - 1,
                        onTap: () => controller.onItemTap(items[i]),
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