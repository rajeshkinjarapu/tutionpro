import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock Data for Notifications
    final notifications = [
      {
        'title': 'Fee Reminder',
        'message': 'Your child\'s fee for August 2026 is pending.',
        'time': '2 hours ago',
        'type': 'fee',
        'icon': Icons.warning_amber_rounded,
        'color': Colors.orange,
      },
      {
        'title': 'Payment Confirmation',
        'message': 'Received ₹2000 towards Tuition Fee.',
        'time': '1 day ago',
        'type': 'payment',
        'icon': Icons.check_circle_outline,
        'color': Colors.green,
      },
      {
        'title': 'Absence Notification',
        'message': 'Aditya was absent today (15 Aug 2026).',
        'time': '2 days ago',
        'type': 'absence',
        'icon': Icons.person_off_outlined,
        'color': Colors.red,
      },
      {
        'title': 'New Homework',
        'message': 'Mathematics homework has been assigned.',
        'time': '2 days ago',
        'type': 'homework',
        'icon': Icons.menu_book_rounded,
        'color': Colors.purple,
      },
      {
        'title': 'General Announcement',
        'message': 'Tomorrow is a holiday due to Independence Day.',
        'time': '3 days ago',
        'type': 'announcement',
        'icon': Icons.campaign_outlined,
        'color': Colors.blue,
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16.0),
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final notif = notifications[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: (notif['color'] as Color).withOpacity(0.1),
              child: Icon(notif['icon'] as IconData, color: notif['color'] as Color),
            ),
            title: Text(notif['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(notif['message'] as String),
                const SizedBox(height: 4),
                Text(
                  notif['time'] as String,
                  style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, fontSize: 12),
                ),
              ],
            ),
            isThreeLine: true,
          );
        },
      ),
    );
  }
}
