import 'package:blonix/constant/app_colors.dart';
import 'package:blonix/data/repository/notification_repository.dart';
import 'package:blonix/view/widgets/custom_appbar.dart';
import 'package:blonix/view/widgets/custom_snackbar.dart';
import 'package:blonix/view/widgets/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'package:dio/dio.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final NotificationRepository _notificationRepository = NotificationRepository();
  List<dynamic> _notifications = [];
  int _unreadCount = 0;
  bool _isLoading = true;
  bool _isLoadingMore = false;
  int _currentPage = 1;
  final int _limit = 20;
  bool _hasMore = true;

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<void> _loadNotifications({bool refresh = false}) async {
    // Batch initial state updates
    if (refresh) {
      setState(() {
        _currentPage = 1;
        _hasMore = true;
        _notifications = [];
        _isLoading = true;
      });
    } else if (!_hasMore) {
      return;
    } else {
      setState(() {
        if (_currentPage == 1) {
          _isLoading = true;
        } else {
          _isLoadingMore = true;
        }
      });
    }

    try {
      final token = await _getToken();
      if (token == null) {
        if (mounted) {
          setState(() {
            _isLoading = false;
            _isLoadingMore = false;
          });
        }
        return;
      }

      // Load notifications and unread count in parallel for better performance
      final notificationsResponse = _notificationRepository.getNotifications(
        token: token,
        page: _currentPage,
        limit: _limit,
      );
      final unreadCountResponse = _notificationRepository.getUnreadCount(token: token);

      final responses = await Future.wait([notificationsResponse, unreadCountResponse]);
      final response = responses[0];
      final unreadResponse = responses[1];

      if (mounted) {
        final List<dynamic> newNotifications = response['data']?['data'] ?? 
                                               response['data']?['notifications'] ?? 
                                               response['notifications'] ?? 
                                               (response['data'] is List ? response['data'] : []);
        
        final newUnreadCount = unreadResponse['data']?['unreadCount'] ?? 
                              unreadResponse['unreadCount'] ?? 
                              0;
        
        // Batch all state updates into a single setState call
        setState(() {
          if (refresh) {
            _notifications = newNotifications;
          } else {
            _notifications.addAll(newNotifications);
          }
          
          _hasMore = newNotifications.length >= _limit;
          if (_hasMore) {
            _currentPage++;
          }
          
          _unreadCount = newUnreadCount;
          _isLoading = false;
          _isLoadingMore = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isLoadingMore = false;
        });
        
        String errorMessage = 'Failed to load notifications';
        if (e is DioException && e.response?.data != null) {
          errorMessage = e.response?.data['message'] ?? errorMessage;
        } else if (e is Exception) {
          errorMessage = e.toString().replaceAll('Exception: ', '');
        }
        
        CustomSnackBar.showError(context, message: errorMessage);
      }
    }
  }

  Future<void> _markAsRead(String notificationId) async {
    try {
      final token = await _getToken();
      if (token == null) return;

      await _notificationRepository.markAsRead(
        token: token,
        notificationId: notificationId,
      );

      // Update local state
      setState(() {
        final index = _notifications.indexWhere((n) => n['_id'] == notificationId || n['id'] == notificationId);
        if (index != -1) {
          _notifications[index]['isRead'] = true;
        }
        if (_unreadCount > 0) {
          _unreadCount--;
        }
      });
    } catch (e) {
      if (mounted) {
        CustomSnackBar.showError(context, message: 'Failed to mark notification as read');
      }
    }
  }

  Future<void> _markAllAsRead() async {
    try {
      final token = await _getToken();
      if (token == null) return;

      await _notificationRepository.markAllAsRead(token: token);

      // Update local state
      setState(() {
        for (var notification in _notifications) {
          notification['isRead'] = true;
        }
        _unreadCount = 0;
      });

      if (mounted) {
        CustomSnackBar.showSuccess(context, message: 'All notifications marked as read');
      }
    } catch (e) {
      if (mounted) {
        CustomSnackBar.showError(context, message: 'Failed to mark all as read');
      }
    }
  }

  Future<void> _deleteNotification(String notificationId) async {
    try {
      final token = await _getToken();
      if (token == null) return;

      await _notificationRepository.deleteNotification(
        token: token,
        notificationId: notificationId,
      );

      // Remove from local state
      final removedNotification = _notifications.firstWhere(
        (n) => n['_id'] == notificationId || n['id'] == notificationId,
        orElse: () => {},
      );
      final wasUnread = removedNotification['isRead'] != true;
      
      setState(() {
        _notifications.removeWhere((n) => n['_id'] == notificationId || n['id'] == notificationId);
        if (wasUnread && _unreadCount > 0) {
          _unreadCount--;
        }
      });

      if (mounted) {
        CustomSnackBar.showSuccess(context, message: 'Notification deleted');
      }
    } catch (e) {
      if (mounted) {
        CustomSnackBar.showError(context, message: 'Failed to delete notification');
      }
    }
  }

  String _formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return '';
    try {
      final date = DateTime.parse(dateString);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inDays == 0) {
        if (difference.inHours == 0) {
          if (difference.inMinutes == 0) {
            return 'Just now';
          }
          return '${difference.inMinutes}m ago';
        }
        return '${difference.inHours}h ago';
      } else if (difference.inDays == 1) {
        return 'Yesterday';
      } else if (difference.inDays < 7) {
        return '${difference.inDays}d ago';
      } else {
        return DateFormat('MMM dd, yyyy').format(date);
      }
    } catch (e) {
      return dateString;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAppBGColor,
      appBar: customAppbar(
        title: 'Notifications',
        context: context,
        actions: [
          if (_unreadCount > 0)
            IconButton(
              onPressed: _markAllAsRead,
              icon: const Icon(Icons.done_all, color: Colors.white),
              tooltip: 'Mark all as read',
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => _loadNotifications(refresh: true),
        color: kAppPrimaryColor,
        child: _isLoading && _notifications.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : _notifications.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.notifications_none, size: 64, color: Colors.grey.withValues(alpha: 0.5)),
                        const SizedBox(height: 16),
                        MyText(
                          text: 'No notifications',
                          size: 16,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _notifications.length + (_isLoadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == _notifications.length) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }

                      final notification = _notifications[index];
                      final isRead = notification['isRead'] ?? false;
                      final id = notification['_id'] ?? notification['id'] ?? '';
                      final title = notification['title'] ?? 'Notification';
                      final message = notification['message'] ?? notification['body'] ?? '';
                      final createdAt = notification['createdAt'] ?? notification['created_at'] ?? '';

                      return Dismissible(
                        key: Key(id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          color: Colors.red,
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (direction) {
                          _deleteNotification(id);
                        },
                        child: InkWell(
                          onTap: () {
                            if (!isRead) {
                              _markAsRead(id);
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: isRead ? kLightBlockColor : kLightBlockColor.withValues(alpha: 0.8),
                              border: Border(
                                left: BorderSide(
                                  color: isRead ? Colors.transparent : kAppPrimaryColor,
                                  width: 4,
                                ),
                              ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: kAppPrimaryColor.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Icon(
                                    Icons.notifications,
                                    color: kAppPrimaryColor,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      MyText(
                                        text: title,
                                        size: 14,
                                        weight: FontWeight.w600,
                                        color: Colors.white,
                                        fontFamily: "SFPRODISPLAY",
                                      ),
                                      const SizedBox(height: 4),
                                      MyText(
                                        text: message,
                                        size: 12,
                                        color: Colors.grey,
                                        fontFamily: "SFPRODISPLAY",
                                        maxLines: 2,
                                        textOverflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 8),
                                      MyText(
                                        text: _formatDate(createdAt),
                                        size: 10,
                                        color: Colors.grey.withValues(alpha: 0.7),
                                        fontFamily: "SFPRODISPLAY",
                                      ),
                                    ],
                                  ),
                                ),
                                if (!isRead)
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: kAppPrimaryColor,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
