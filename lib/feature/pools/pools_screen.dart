import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/feature/event_details/widgets/details_widgets.dart';
import 'package:diamond_club/feature/pools/pools_controllers.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class PoolsScreen extends GetView<PoolsController> {
  const PoolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              const DetailsTopBar(),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                  children: [
                    Text(
                      'Pools & Beach',
                      style: AppText.sans(
                        size: 24,
                        weight: FontWeight.w600,
                        color: DcColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    for (final pool in controller.pools)
                      _PoolRow(
                        pool: pool,
                        onTap: () => controller.onPoolTap(pool),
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

class _PoolRow extends StatelessWidget {
  const _PoolRow({required this.pool, required this.onTap});

  final PoolModel pool;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        pool.name,
                        style: AppText.sans(
                          size: 16,
                          weight: FontWeight.w600,
                          color: DcColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          SvgPicture.asset(ImagesLink.map, color: DcColors.textGrey,),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              pool.location,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.sans(
                                size: 14,
                                color: DcColors.textGrey,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'View Details',
                        style: AppText.sans(
                          size: 16,
                          color: DcColors.textDark,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: SizedBox(
                    width: 126,
                    height: 112,
                    child: AppImage(pool.thumbnail),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: DcColors.divider),
        ],
      ),
    );
  }
}