import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/feature/events/events_screen.dart';
import 'package:diamond_club/feature/explore/explore_screen.dart';
import 'package:diamond_club/feature/navigation/navigation_controller.dart';
import 'package:diamond_club/feature/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class NavigationScreen extends GetView<NavigationController> {
  const NavigationScreen({super.key});

  static const List<Widget> _pages = [
    ExploreScreen(),
    EventsScreen(),
    ProfileScreen(),
  ];

  static final List<_NavItem> _items = [
    _NavItem(
      icon: ImagesLink.explore,
      activeIcon: ImagesLink.exploreActive,
      label: 'Explore',
    ),
    _NavItem(
      icon: ImagesLink.events,
      activeIcon: ImagesLink.eventsActive,
      label: 'Events',
    ),
    _NavItem(
      icon: ImagesLink.profile,
      activeIcon: ImagesLink.profileActive,
      label: 'Profile',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
            () => IndexedStack(
          index: controller.currentIndex.value,
          children: _pages,
        ),
      ),
      bottomNavigationBar: Obx(() {
        final selected = controller.currentIndex.value;

        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: DcColors.divider)),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 64,
              child: Row(
                children: List.generate(_items.length, (i) {
                  final item = _items[i];
                  final isSelected = i == selected;

                  return Expanded(
                    child: InkWell(
                      onTap: () => controller.changeTab(i),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            isSelected ? item.activeIcon : item.icon,
                            width: 24,
                            height: 24,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.label,
                            style: AppText.sans(
                              size: 11,
                              weight: FontWeight.w500,
                              color: isSelected
                                  ? DcColors.gold
                                  : DcColors.textGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _NavItem {
  final String icon;
  final String activeIcon;
  final String label;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}