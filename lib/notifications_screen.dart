// lib/notifications_screen.dart

import 'package:flutter/material.dart';

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

// --- Notification Item Data Model ---
enum NotificationCategory {
  privateMessage,
  societyMessage,
  newEvent,
  eventUpdate,
}

class NotificationItem {
  final String title;
  final String brief;
  final NotificationCategory category;
  final DateTime timestamp; // Added for sorting/display
  bool isRead; // Added to track read status

  NotificationItem({
    required this.title,
    required this.brief,
    required this.category,
    required this.timestamp,
    this.isRead = false,
  });

  // Helper to get display name for category
  String get categoryName {
    switch (category) {
      case NotificationCategory.privateMessage:
        return 'Private Message';
      case NotificationCategory.societyMessage:
        return 'Society Message';
      case NotificationCategory.newEvent:
        return 'New Event';
      case NotificationCategory.eventUpdate:
        return 'Event Update';
    }
  }

  // Removed categoryColor getter as it's no longer needed for unified color
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // Mock list of notifications
  List<NotificationItem> _notifications = [
    NotificationItem(
      title: 'Welcome to IESC App!',
      brief: 'Explore new features and connect with your community.',
      category: NotificationCategory.privateMessage,
      timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      isRead: false,
    ),
    NotificationItem(
      title: 'Flutter Workshop Announced!',
      brief: 'Join our upcoming Flutter workshop on July 25th. Register now!',
      category: NotificationCategory.newEvent,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      isRead: false,
    ),
    NotificationItem(
      title: 'AI Society Meeting Reminder',
      brief: 'Don\'t forget our weekly AI Society meeting today at 5 PM in Room 301.',
      category: NotificationCategory.societyMessage,
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      isRead: true,
    ),
    NotificationItem(
      title: 'Event Location Change: Hackathon',
      brief: 'The annual Hackathon location has been changed to the Main Auditorium. Please check the event details.',
      category: NotificationCategory.eventUpdate,
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      isRead: false,
    ),
    NotificationItem(
      title: 'New Promocode Available!',
      brief: 'Exclusive discount for Campus Bookstore. Check your promocodes section!',
      category: NotificationCategory.privateMessage,
      timestamp: DateTime.now().subtract(const Duration(days: 3)),
      isRead: true,
    ),
    NotificationItem(
      title: 'Volunteering Opportunity',
      brief: 'Help organize the upcoming tech fair. Sign up by next Friday!',
      category: NotificationCategory.societyMessage,
      timestamp: DateTime.now().subtract(const Duration(days: 5)),
      isRead: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Sort notifications by timestamp, unread first
    _notifications.sort((a, b) {
      if (a.isRead == b.isRead) {
        return b.timestamp.compareTo(a.timestamp); // Sort by newest first if read status is same
      } else {
        return a.isRead ? 1 : -1; // Unread (false) comes before read (true)
      }
    });

    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: kTextColor,
            fontSize: 24, // Consistent with other secondary screens
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: kBackgroundColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: kTextColor), // Ensures back button is visible
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: _notifications.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.notifications_none, size: 80, color: kPrimaryPink.withOpacity(0.6)),
                      const SizedBox(height: 20),
                      Text(
                        'Your notifications will appear here!',
                        style: TextStyle(fontSize: 18, color: kTextColor.withOpacity(0.7)),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Stay tuned for updates on events, certificates, and club announcements.',
                        style: TextStyle(fontSize: 14, color: kTextColor.withOpacity(0.6)),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: _notifications.length,
                itemBuilder: (context, index) {
                  final notification = _notifications[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    color: kBackgroundColor, // Always white background
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16.0),
                      leading: Icon(
                        _getCategoryIcon(notification.category),
                        color: kPrimaryPink, // Unified icon color
                        size: 30,
                      ),
                      title: Text(
                        notification.title,
                        style: TextStyle(
                          fontWeight: notification.isRead ? FontWeight.normal : FontWeight.bold,
                          fontSize: 18,
                          color: kTextColor,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(
                            notification.brief,
                            style: TextStyle(fontSize: 14, color: kTextColor.withOpacity(0.7)),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: kPrimaryPink.withOpacity(0.2), // Pale pink background for category tag
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                notification.categoryName,
                                style: const TextStyle( // Unified text color for category tag
                                  fontSize: 12,
                                  color: kPrimaryPink,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Text(
                              _formatTimestamp(notification.timestamp),
                              style: TextStyle(fontSize: 10, color: kTextColor.withOpacity(0.5)),
                            ),
                          ),
                        ],
                      ),
                      onTap: () {
                        setState(() {
                          notification.isRead = true; // Mark as read on tap
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Notification: ${notification.title}', style: TextStyle(color: kBackgroundColor)),
                            backgroundColor: kPrimaryPink,
                          ),
                        );
                        // In a real app, you might navigate to a detail page
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }

  // Helper to get icon based on category
  IconData _getCategoryIcon(NotificationCategory category) {
    switch (category) {
      case NotificationCategory.privateMessage:
        return Icons.message;
      case NotificationCategory.societyMessage:
        return Icons.group;
      case NotificationCategory.newEvent:
        return Icons.event;
      case NotificationCategory.eventUpdate:
        return Icons.update;
      default:
        return Icons.notifications;
    }
  }

  // Helper to format timestamp
  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }
}
