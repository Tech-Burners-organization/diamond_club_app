import 'package:diamond_club/config/app_colors.dart';
import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/content_models.dart';
import 'package:diamond_club/feature/events/events_controller.dart';
import 'package:diamond_club/widgets/asset_backdrop.dart';
import 'package:diamond_club/widgets/hero_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class EventsScreen extends GetView<EventsController> {
  const EventsScreen({super.key});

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
              image: ImagesLink.eventsHero,
              title: 'Passover Collection 2027',
              subtitle: 'World-Class Hospitality, Exceptional Moments',
              onInquire: controller.onInquire,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
              child: Text(
                'Passover Programs - 2027',
                style: AppText.sans(
                  size: 20,
                  weight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
            ),
            ...controller.programs.map(
                  (p) => _ProgramCard(
                program: p,
                onTap: () => controller.onProgramTap(p),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _ProgramCard extends StatelessWidget {
  const _ProgramCard({required this.program, required this.onTap});

  final ProgramModel program;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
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
                AssetBackdrop(
                  image: program.image,
                  topOpacity: 0.05,
                  bottomOpacity: 0.75,
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          program.title.toUpperCase(),
                          style: AppText.serif(
                            size: 22,
                            weight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          program.subtitle,
                          style: AppText.sans(size: 14),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset(
                              ImagesLink.map,
                              width: 16,
                              height: 16,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              program.location.toUpperCase(),
                              style: AppText.sans(
                                size: 12,
                                weight: FontWeight.w500,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}