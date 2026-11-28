/*
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatyou_eat/services/api_service.dart';
import 'package:whatyou_eat/services/socket_service.dart';

class AppNotification {
  final String id;
  final String type;
  final String actorId;
  final String actorName;
  final String actorImage;
  final String message;
  final String? extraCount;
  final String? postId;
  final bool isRead;
  final DateTime createdAt;

  AppNotification({
    required this.id,
    required this.type,
    required this.actorId,
    required this.actorName,
    required this.actorImage,
    required this.message,
    this.extraCount,
    this.postId,
    required this.isRead,
    required this.createdAt,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    final actor = json['actor'] as Map<String, dynamic>? ?? {};
    final data  = json['data']  as Map<String, dynamic>? ?? {};
    final int others = (json['othersCount'] as int?) ?? 0;
    final String type = json['type'] ?? 'like';

    return AppNotification(
      id:         json['_id']?.toString() ?? '',
      type:       type,
      actorId:    actor['_id']?.toString() ?? '',
      actorName:  actor['name'] ?? actor['userName'] ?? 'Someone',
      actorImage: actor['profileImage'] ?? '',
      message:    _buildMessage(type, others),
      extraCount: others > 0 ? 'and $others others' : null,
      postId:     (data['postId'] ?? json['post'])?.toString(),
      isRead:     json['isRead'] ?? false,
      createdAt:  json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt']) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  static String _buildMessage(String type, int others) {
    switch (type) {
      case 'post:like':           return 'reacted to your post.';
      case 'post:comment':        return 'commented on your post.';
      case 'comment:reply':       return 'replied to your comment.';
      case 'comment:mention':
      case 'post:mention':        return 'mentioned you in a comment.';
      case 'follow:follow':
      case 'follow':              return 'followed your profile.';
      case 'follow:request':      return 'sent you a follow request.';
      case 'follow:accept':
      case 'follow_accepted':     return 'accepted your follow request.';
      case 'follow:unfollow':     return 'unfollowed you.';
      case 'message:new':         return 'sent you a message.';
      default:                    return 'interacted with you.';
    }
  }

  String get groupLabel {
    final diff = DateTime.now().difference(createdAt).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return 'Older';
  }

  String get timeAgo {
    final diff = DateTime.now().difference(createdAt);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24)   return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}

class NotificationsController extends GetxController {
  final ApiService _apiService = ApiService();

  var notifications = <AppNotification>[].obs;
  var isLoading     = true.obs;
  var isSelectMode  = false.obs;
  var selectedIds   = <String>{}.obs;
  var unreadCount   = 0.obs;

  int _currentPage = 1;
  static const int _limit = 20;
  var hasMore = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
    loadUnreadCount();
    _listenToSocket();
    _setupReconnect();
  }

  void _setupReconnect() {
    SocketService.instance.addReconnectListener(() {
      loadNotifications(isRefresh: true);
      loadUnreadCount();
    });
  }

  void _listenToSocket() {
    // ── Direct notification ─────────────────────────────────
    SocketService.instance.on('notification:new', (data) {
      try {
        final map = data as Map<String, dynamic>;
        final n = AppNotification.fromJson(map);
        notifications.insert(0, n);
        unreadCount.value++;
      } catch (e) {
        print('⚠ notification parse error: $e');
      }
    });

    // ── Post events ─────────────────────────────────────────
    SocketService.instance.on('post:created',       (_) => _refreshNotifications());
    SocketService.instance.on('post:like-updated', (_) => _refreshNotifications());
    SocketService.instance.on('post:liked',         (_) => _refreshNotifications());
    SocketService.instance.on('post:comment',       (_) => _refreshNotifications());
    SocketService.instance.on('post:comment-added', (_) => _refreshNotifications());
    SocketService.instance.on('post:share',         (_) => _refreshNotifications());

    // ── Comment events ───────────────────────────────────────
    SocketService.instance.on('comment:like',  (_) => _refreshNotifications());
    SocketService.instance.on('comment:reply', (_) => _refreshNotifications());

    // ── Follow events ────────────────────────────────────────
    SocketService.instance.on('follow',           (_) => _refreshNotifications());
    SocketService.instance.on('follow:updated',   (_) => _refreshNotifications());
    SocketService.instance.on('follow:accepted',  (_) => _refreshNotifications());
    SocketService.instance.on('follow:unfollow',  (_) => _refreshNotifications());

    // ── Message events ───────────────────────────────────────
    SocketService.instance.on('message:new', (_) => _refreshNotifications());
  }

  void _refreshNotifications() {
    loadNotifications(isRefresh: true);
    loadUnreadCount();
  }

  Future<void> loadNotifications({bool isRefresh = false}) async {
    if (isRefresh) {
      _currentPage = 1;
      hasMore.value = true;
    }

    isLoading.value = true;

    final result = await _apiService.getNotifications(
      page: _currentPage,
      limit: _limit,
    );

    isLoading.value = false;

    if (result['success'] == true) {
      final List raw = result['data'] ?? [];
      final parsed = raw
          .whereType<Map<String, dynamic>>()
          .map(AppNotification.fromJson)
          .toList();

      if (isRefresh) {
        notifications.value = parsed;
      } else {
        notifications.addAll(parsed);
      }

      final meta = result['meta'];
      if (meta != null) {
        final int total = meta['total'] ?? 0;
        hasMore.value = notifications.length < total;
      } else {
        hasMore.value = parsed.length == _limit;
      }
    } else {
      Get.snackbar(
        'Error',
        result['message'] ?? 'Failed to load notifications',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> loadUnreadCount() async {
    unreadCount.value = await _apiService.getUnreadCount();
  }

  Future<void> loadMore() async {
    if (!hasMore.value || isLoading.value) return;
    _currentPage++;
    await loadNotifications();
  }

  Future<void> refresh() => loadNotifications(isRefresh: true);

  Future<void> markAsRead(String id) async {
    _updateLocalRead(id, true);
    await _apiService.markNotificationsRead(ids: [id]);
    await loadUnreadCount();
  }

  Future<void> markAllAsRead() async {
    final updated = notifications.map((n) => AppNotification(
      id: n.id, type: n.type, actorId: n.actorId,
      actorName: n.actorName, actorImage: n.actorImage,
      message: n.message, extraCount: n.extraCount,
      postId: n.postId, isRead: true, createdAt: n.createdAt,
    )).toList();
    notifications.value = updated;
    unreadCount.value = 0;
    await _apiService.markNotificationsRead();
  }

  void _updateLocalRead(String id, bool read) {
    final idx = notifications.indexWhere((n) => n.id == id);
    if (idx == -1) return;
    final old = notifications[idx];
    notifications[idx] = AppNotification(
      id: old.id, type: old.type, actorId: old.actorId,
      actorName: old.actorName, actorImage: old.actorImage,
      message: old.message, extraCount: old.extraCount,
      postId: old.postId, isRead: read, createdAt: old.createdAt,
    );
  }

  Future<void> removeSelected() async {
    final ids = selectedIds.toList();
    notifications.removeWhere((n) => ids.contains(n.id));
    exitSelectMode();

    if (ids.length == 1) {
      await _apiService.deleteNotification(id: ids.first);
    } else {
      await _apiService.deleteMultipleNotifications(ids: ids);
    }

    await loadUnreadCount();
  }

  void enterSelectMode(String firstId) {
    isSelectMode.value = true;
    selectedIds.add(firstId);
  }

  void exitSelectMode() {
    isSelectMode.value = false;
    selectedIds.clear();
  }

  void toggleSelect(String id) {
    if (selectedIds.contains(id)) {
      selectedIds.remove(id);
    } else {
      selectedIds.add(id);
    }
  }

  void selectAll()   => selectedIds.value = notifications.map((n) => n.id).toSet();
  void deselectAll() => selectedIds.clear();

  bool get allSelected =>
      notifications.isNotEmpty && selectedIds.length == notifications.length;

  List<Map<String, dynamic>> get grouped {
    final order = ['Today', 'Yesterday', 'Older'];
    final Map<String, List<AppNotification>> map = {};
    for (final n in notifications) {
      map.putIfAbsent(n.groupLabel, () => []).add(n);
    }
    return order
        .where((g) => map.containsKey(g))
        .map((g) => {'group': g, 'items': map[g]!})
        .toList();
  }

  @override
  void onClose() {
    super.onClose();
  }
}*/
