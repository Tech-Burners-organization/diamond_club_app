/*
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:whatyou_eat/config/app_colors.dart';
import 'package:whatyou_eat/config/imagesUrl.dart';
import 'package:whatyou_eat/feature/homepage/controller/home_screen_controller.dart';
import 'package:whatyou_eat/routes/routes.dart';
import 'controller/notifications_controller.dart';

class NotificationsScreen extends GetView<NotificationsController> {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return _buildSkeleton();
                }
                if (controller.notifications.isEmpty) {
                  return _buildEmptyState();
                }
                return _buildList();
              }),
            ),

            // ── Bottom action bar (select mode) ──────────────────────────
            Obx(() => controller.isSelectMode.value
                ? _buildBottomBar()
                : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }

  // ── AppBar ─────────────────────────────────────────────────────────────────
  Widget _buildAppBar() {
    return Obx(() {
      final selectMode = controller.isSelectMode.value;
      final count      = controller.selectedIds.length;

      return Builder(
        builder: (context) => Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Row(
            children: [
              // Back / Close button
              IconButton(
                onPressed: () => Get.back(),
                icon: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFFFBCB1), width: 1.5),
                  ),
                  child: const Icon(Icons.chevron_left, size: 22, color: Colors.black87),
                ),
              ),
        
              // Title
              Expanded(
                child: Text(
                  selectMode
                      ? (count > 0 ? '$count Selected' : 'Select')
                      : 'Notifications',
                  style: GoogleFonts.barlow(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: selectMode ? AppColors.primaryColor : Colors.black,
                  ),
                ),
              ),
        
              // Right icon: menu (normal) or hidden (select mode)
              Obx(() {
                final hasNotifications = controller.notifications.isNotEmpty;
                if (selectMode) {
                  return IconButton(
                    onPressed: controller.exitSelectMode,
                    icon: const Icon(Icons.close, color: Colors.black87),
                  );
                }
                return IconButton(
                  onPressed: hasNotifications
                      ? () => _showMenuSheet(context)
                      : null,
                  icon: Opacity(
                    opacity: hasNotifications ? 1.0 : 0.35,
                    child: SvgPicture.asset(ImagesLink.menuIcon, height: 24),
                  ),
                );
              }),
            ],
          ),
        ),
      );
    });
  }

  // ── Notification List ──────────────────────────────────────────────────────
  Widget _buildList() {
    return RefreshIndicator(
      color: AppColors.primaryColor,
      onRefresh: controller.refresh,
      child: Obx(() {
        final groups = controller.grouped;
        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 16),
          itemCount: groups.fold<int>(0, (sum, g) =>
          sum + 1 + (g['items'] as List).length),
          itemBuilder: (context, index) {
            // flatten groups into a single index stream
            int cursor = 0;
            for (final group in groups) {
              if (index == cursor) {
                return _buildGroupHeader(group['group'] as String);
              }
              cursor++;
              final items = group['items'] as List<AppNotification>;
              if (index < cursor + items.length) {
                return _buildTile(items[index - cursor]);
              }
              cursor += items.length;
            }
            return const SizedBox.shrink();
          },
        );
      }),
    );
  }

  Widget _buildGroupHeader(String label) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: Colors.black54,
        ),
      ),
    );
  }

  Widget _buildTile(AppNotification n) {
    return Obx(() {
      final isSelected  = controller.selectedIds.contains(n.id);
      final selectMode  = controller.isSelectMode.value;

      return GestureDetector(
        onTap: () {
          if (selectMode) {
            controller.toggleSelect(n.id);
          } else {
            controller.markAsRead(n.id);
            // Navigate based on type
            if (n.postId != null && n.type == 'post:like') {
              // Like/React notification → Likes sheet খুলবে
              Get.back();
              final homeController = Get.find<HomeController>();
              homeController.openLikesFromNotification(n.postId!);
            } else if (n.postId != null &&
                (n.type.startsWith('post:comment') ||
                    n.type.startsWith('comment:'))) {
              // Comment/Reply notification → Comments sheet খুলবে
              Get.back();
              final homeController = Get.find<HomeController>();
              homeController.openPostFromNotification(n.postId!);
            } else if (n.type.startsWith('follow')) {
              Get.toNamed(AppRoutes.USER_PROFILE, arguments: {
                'userId':   n.actorId,
                'userName': n.actorName,
                'userHandle': '',
                'userImage':  n.actorImage,
                'followStatus': 'follow',
              });
            }
          }
        },
        onLongPress: () {
          if (!selectMode) controller.enterSelectMode(n.id);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          color: isSelected
              ? const Color(0xFFFFECEC)
              : n.isRead
              ? Colors.white
              : const Color(0xFFFFF7F6),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ── Checkbox (select mode) ────────────────────────────────
              if (selectMode)
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(4),
                      color: isSelected
                          ? AppColors.primaryColor
                          : Colors.transparent,
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primaryColor
                            : const Color(0xFFE0E0E0),
                        width: 1.5,
                      ),
                    ),
                    child: isSelected
                        ? const Icon(Icons.check,
                        size: 14, color: Colors.white)
                        : null,
                  ),
                ),

              // ── Avatar ───────────────────────────────────────────────
              Stack(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: const Color(0xFFEFF0F3),
                    backgroundImage: n.actorImage.isNotEmpty
                        ? NetworkImage(n.actorImage)
                        : null,
                    child: n.actorImage.isEmpty
                        ? const Icon(Icons.person,
                        size: 24, color: Colors.grey)
                        : null,
                  ),
                  // type icon badge
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                      child: Icon(
                        _iconForType(n.type),
                        size: 10,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),

              // ── Text ─────────────────────────────────────────────────
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: GoogleFonts.inter(
                            fontSize: 14, color: Colors.black87, height: 1.4),
                        children: [
                          TextSpan(
                            text: n.actorName,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          if (n.extraCount != null) ...[
                            const TextSpan(text: ' '),
                            TextSpan(
                              text: n.extraCount,
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ],
                          const TextSpan(text: ' '),
                          TextSpan(text: n.message),
                        ],
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Text(
                          n.timeAgo,
                          style: GoogleFonts.inter(
                              fontSize: 12, color: Colors.grey.shade500),
                        ),
                        if (!n.isRead) ...[
                          const SizedBox(width: 6),
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  // ── Bottom Bar ─────────────────────────────────────────────────────────────
  Widget _buildBottomBar() {
    return Obx(() {
      final all = controller.allSelected;
      return Container(
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
        child: Row(
          children: [
            // Select All / Deselect All
            Expanded(
              child: GestureDetector(
                onTap: all
                    ? controller.deselectAll
                    : controller.selectAll,
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: AppColors.primaryColor, width: 1.5),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        all
                            ? Icons.remove_done_rounded
                            : Icons.done_all_rounded,
                        color: AppColors.primaryColor,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        all ? 'Deselect All' : 'Select All',
                        style: GoogleFonts.inter(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Remove
            Expanded(
              child: GestureDetector(
                onTap: controller.selectedIds.isEmpty
                    ? null
                    : controller.removeSelected,
                child: Opacity(
                  opacity:
                  controller.selectedIds.isEmpty ? 0.4 : 1.0,
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.delete_outline_rounded,
                            color: Colors.white, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          'Remove',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  // ── Empty State ────────────────────────────────────────────────────────────
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF7F6),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: SvgPicture.asset(
                ImagesLink.notificationIcon,
                color: const Color(0xFFCF0304),
                height: 32,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'No Notifications Yet',
            style: GoogleFonts.barlow(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'When someone likes, comments, or follows\nyou, you\'ll see it here.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
                fontSize: 14, color: Colors.grey.shade500, height: 1.5),
          ),
        ],
      ),
    );
  }

  // ── Skeleton ───────────────────────────────────────────────────────────────
  Widget _buildSkeleton() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: 8,
      itemBuilder: (_, i) => Padding(
        padding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            _Shimmer(child: Container(
              width: 48, height: 48,
              decoration: const BoxDecoration(
                  color: Colors.white, shape: BoxShape.circle),
            )),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Shimmer(child: Container(
                    height: 13, width: 200,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6)),
                  )),
                  const SizedBox(height: 6),
                  _Shimmer(child: Container(
                    height: 11, width: 80,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6)),
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Helpers ────────────────────────────────────────────────────────────────
  IconData _iconForType(String type) {
    if (type.startsWith('post:like'))     return Icons.favorite;
    if (type.startsWith('post:comment'))  return Icons.chat_bubble;
    if (type.startsWith('comment:reply')) return Icons.reply;
    if (type.contains('mention'))         return Icons.alternate_email;
    if (type == 'follow:unfollow')        return Icons.person_remove_outlined;
    if (type.startsWith('follow'))        return Icons.person;
    if (type == 'message:new')            return Icons.message_rounded;
    return Icons.notifications;
  }

  void _showMenuSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // drag handle
              Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),

              ListTile(
                leading: const Icon(Icons.checklist_rounded),
                title: Text(
                  'Select notifications',
                  style: GoogleFonts.inter(fontSize: 15),
                ),
                onTap: () {
                  Get.back(); // close sheet
                  // first notification কে seed হিসেবে দিয়ে select mode শুরু
                  if (controller.notifications.isNotEmpty) {
                    controller.isSelectMode.value = true;
                    controller.selectedIds.clear();
                  }
                },
              ),

              ListTile(
                leading: const Icon(Icons.done_all_rounded,
                    color: Colors.black87),
                title: Text(
                  'Mark all as read',
                  style: GoogleFonts.inter(fontSize: 15),
                ),
                onTap: () {
                  Get.back();
                  controller.markAllAsRead();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Shimmer ────────────────────────────────────────────────────────────────────
class _Shimmer extends StatefulWidget {
  final Widget child;
  const _Shimmer({required this.child});
  @override
  State<_Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<_Shimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat();
    _anim = Tween<double>(begin: -1.5, end: 1.5)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, child) => ShaderMask(
        shaderCallback: (bounds) => LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: const [
            Color(0xFFEEEEEE),
            Color(0xFFF5F5F5),
            Color(0xFFEEEEEE),
          ],
          stops: const [0.0, 0.5, 1.0],
          transform: _SlideTransform(_anim.value),
        ).createShader(bounds),
        child: child,
      ),
      child: widget.child,
    );
  }
}

class _SlideTransform extends GradientTransform {
  final double v;
  const _SlideTransform(this.v);
  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) =>
      Matrix4.translationValues(bounds.width * v, 0, 0);
}*/
