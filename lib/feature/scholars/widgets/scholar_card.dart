import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/data/models/people_places_models.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';

class ScholarCard extends StatelessWidget {
  const ScholarCard({
    super.key,
    required this.item,
    this.expanded = false,
    this.onTap,
    this.avatarSize = 120,
  });

  final ScholarItem item;

  /// true hole parent er pura height nibe (details slider), full text dekhabe
  final bool expanded;

  /// null na hole list mode: text truncate + "See details >"
  final VoidCallback? onTap;

  /// list e 120, details e 160
  final double avatarSize;

  static const Color gold = Color(0xFFF2CC5A);

  bool get _isPlaceholder => item.comingSoon || item.image.isEmpty;

  @override
  Widget build(BuildContext context) {
    final radius = avatarSize / 2;
    final isList = onTap != null;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Padding(
            padding: EdgeInsets.only(top: radius),
            child: Container(
              width: double.infinity,
              height: expanded ? double.infinity : null,
              padding: EdgeInsets.fromLTRB(16, radius + 14, 16, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: gold),
              ),
              child: Column(
                mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
                children: [
                  Text(
                    item.name.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: AppText.sans(
                      size: 14,
                      weight: FontWeight.w700,
                      color: DcColors.textDark,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (expanded)
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          item.detail,
                          textAlign: TextAlign.center,
                          style: AppText.sans(
                            size: 13,
                            color: DcColors.textDark,
                            height: 1.5,
                          ),
                        ),
                      ),
                    )
                  else
                    Text(
                      item.summary,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: AppText.sans(
                        size: 13,
                        color: DcColors.textGrey,
                        height: 1.45,
                      ),
                    ),
                  if (isList) ...[
                    const SizedBox(height: 10),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item.comingSoon ? 'Coming soon' : 'See details',
                          style: AppText.sans(
                            size: 13,
                            weight: FontWeight.w600,
                            color: DcColors.textDark,
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right,
                          size: 18,
                          color: DcColors.textDark,
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          _avatar(),
        ],
      ),
    );
  }

  /// Yellow circle (full size) + photo circle (choto) bottom e lagano.
  /// Fole yellow ongsho top e mota crescent, bottom e photo ar yellow ek sathe.
  Widget _avatar() {
    final topGap = avatarSize * 0.040; // ~8 @120, ~10 @160
    final inner = avatarSize - topGap;

    final Widget content = _isPlaceholder
        ? Container(
      color: const Color(0xFFE6EEFB),
      alignment: Alignment.center,
      child: Icon(
        Icons.person,
        size: inner * 0.7,
        color: const Color(0xFF4A97FF),
      ),
    )
        : AppImage(item.image);

    return Container(
      width: avatarSize,
      height: avatarSize,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: gold,
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          width: inner,
          height: inner,
          child: ClipOval(child: content),
        ),
      ),
    );
  }
}