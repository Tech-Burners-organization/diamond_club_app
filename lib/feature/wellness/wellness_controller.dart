import 'package:diamond_club/data/amenity_data.dart';
import 'package:diamond_club/data/models/amenity_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WellnessController extends GetxController {
  /// Resort onujayi alada sections (null hole default placeholder)
  late final List<WellnessSection> sections =
  Get.arguments is List<WellnessSection>
      ? Get.arguments as List<WellnessSection>
      : AmenityData.wellnessSections;

  final ScrollController scrollController = ScrollController();
  late final List<GlobalKey> sectionKeys =
  List.generate(sections.length, (_) => GlobalKey());
  final GlobalKey tabsKey = GlobalKey();

  final RxInt activeTab = 0.obs;

  bool _programmatic = false;

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_onScroll);
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  double? _tabsBottom() {
    final box = tabsKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached) return null;
    return box.localToGlobal(Offset.zero).dy + box.size.height;
  }

  double? _sectionTop(int index) {
    final box =
    sectionKeys[index].currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached) return null;
    return box.localToGlobal(Offset.zero).dy;
  }

  void _onScroll() {
    if (_programmatic) return;

    final tabsBottom = _tabsBottom();
    if (tabsBottom == null) return;

    var active = 0;
    for (int i = 0; i < sectionKeys.length; i++) {
      final top = _sectionTop(i);
      if (top != null && top <= tabsBottom + 24) active = i;
    }

    // Shesh porjonto scroll hole last tab active
    final position = scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 2) {
      active = sections.length - 1;
    }

    if (active != activeTab.value) activeTab.value = active;
  }

  Future<void> onTabTap(int index) async {
    activeTab.value = index;

    final top = _sectionTop(index);
    final tabsBottom = _tabsBottom();
    if (top == null || tabsBottom == null) return;

    final target = (scrollController.offset + top - tabsBottom - 8)
        .clamp(0.0, scrollController.position.maxScrollExtent)
        .toDouble();

    _programmatic = true;
    await scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
    _programmatic = false;
  }

  /// See details: Spa details screen reuse kora, data arguments e jay
  void onItemTap(WellnessItem item) {
    Get.toNamed(AppRoutes.SPA, arguments: item.detail);
  }
}