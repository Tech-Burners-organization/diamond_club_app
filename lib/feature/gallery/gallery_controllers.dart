import 'package:diamond_club/data/gallery_data.dart';
import 'package:diamond_club/data/models/gallery_models.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Screen 1: Resort Gallery
class ResortGalleryController extends GetxController {
  /// Resort theke ashle oi resort er sections, na hole default
  late final List<GallerySection> sections =
  Get.arguments is List<GallerySection>
      ? Get.arguments as List<GallerySection>
      : GalleryData.defaults;

  final ScrollController scrollController = ScrollController();
  late final List<GlobalKey> sectionKeys =
  List.generate(sections.length, (_) => GlobalKey());
  final GlobalKey tabsKey = GlobalKey();

  final RxInt activeTab = 0.obs;
  final RxBool titleCollapsed = false.obs;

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
    titleCollapsed.value = scrollController.offset > 40;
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

  int flatIndex(int sectionIndex, int imageIndex) {
    var count = 0;
    for (int i = 0; i < sectionIndex; i++) {
      count += sections[i].images.length;
    }
    return count + imageIndex;
  }

  void onPhotoTap(int sectionIndex, int imageIndex) {
    Get.toNamed(
      AppRoutes.GALLERYPREVIEW,
      arguments: {
        'sections': sections,
        'index': flatIndex(sectionIndex, imageIndex),
      },
    );
  }
}

/// Screen 2: Image Preview
class GalleryPreviewController extends GetxController {
  late final List<GallerySection> sections;
  late final List<GalleryPhoto> photos;
  late final PageController pageController;
  final RxInt current = 0.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>;
    sections = args['sections'] as List<GallerySection>;
    current.value = args['index'] as int;

    photos = [
      for (int i = 0; i < sections.length; i++)
        for (final image in sections[i].images)
          GalleryPhoto(sectionIndex: i, image: image),
    ];

    pageController = PageController(
      initialPage: current.value,
      viewportFraction: 0.92,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void onPageChanged(int index) => current.value = index;

  int get currentSection => photos[current.value].sectionIndex;

  void jumpToSection(int sectionIndex) {
    pageController.jumpToPage(
      photos.indexWhere((p) => p.sectionIndex == sectionIndex),
    );
  }

  String get counter {
    final total = photos.length.toString().padLeft(2, '0');
    final index = (current.value + 1).toString().padLeft(2, '0');
    return '$index/$total';
  }
}