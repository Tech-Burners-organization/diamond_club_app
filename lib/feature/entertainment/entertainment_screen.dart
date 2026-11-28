import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/feature/entertainment/entertainment_controllers.dart';
import 'package:diamond_club/feature/event_details/widgets/details_widgets.dart';
import 'package:diamond_club/widgets/info_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class EntertainmentScreen extends GetView<EntertainmentController> {
  const EntertainmentScreen({super.key});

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
              const DetailsTopBar(newBackButton: true),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                  children: [
                    Text(
                      'Entertainment',
                      style: AppText.sans(
                        size: 24,
                        weight: FontWeight.w500,
                        color: DcColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    for (int i = 0; i < items.length; i++)
                      InfoRow(
                        image: items[i].image,
                        title: items[i].title,
                        description: items[i].summary,
                        showDivider: i != items.length - 1,
                        onTap: () => controller.onItemTap(i),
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