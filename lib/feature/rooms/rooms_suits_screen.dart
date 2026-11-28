import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/data/models/room_models.dart';
import 'package:diamond_club/feature/event_details/widgets/details_widgets.dart';
import 'package:diamond_club/feature/rooms/rooms_controllers.dart';
import 'package:diamond_club/widgets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class RoomsSuitsScreen extends GetView<RoomsController> {
  const RoomsSuitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[
      Text(
        'Rooms & Suits',
        style: AppText.sans(
          size: 22,
          weight: FontWeight.w700,
          color: DcColors.textDark,
        ),
      ),
      const SizedBox(height: 16),
    ];

    // group badle gele notun heading boshe
    String? lastGroup;
    for (final room in controller.rooms) {
      if (room.group.isNotEmpty && room.group != lastGroup) {
        children.add(_GroupHeader(room.group));
        lastGroup = room.group;
      }
      children.add(
        _RoomCard(room: room, onTap: () => controller.onRoomTap(room)),
      );
    }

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
                  children: children,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppText.sans(
              size: 13,
              weight: FontWeight.w600,
              color: DcColors.textDark,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 6),
          const Divider(height: 1, color: DcColors.divider),
        ],
      ),
    );
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard({required this.room, required this.onTap});

  final RoomModel room;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 12,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  width: 84,
                  height: 76,
                  child: AppImage(room.thumbnail),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      room.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.sans(
                        size: 14,
                        weight: FontWeight.w700,
                        color: DcColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (room.beds.isNotEmpty)
                      Text(
                        room.beds,
                        style: AppText.sans(size: 12, color: DcColors.textDark),
                      ),
                    if (room.view.isNotEmpty)
                      Text(
                        room.view,
                        style: AppText.sans(size: 12, color: DcColors.textDark),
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