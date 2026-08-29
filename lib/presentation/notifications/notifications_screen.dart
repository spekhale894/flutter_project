import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  final List<Map<String, String>> _notifications = const [
    {
      'title': 'Appointment Confirmed',
      'body': 'Your appointment with Dr. Sarah Jenkins is booked for Sept 1 at 10:00 AM.',
      'time': '2 hours ago',
      'type': 'success',
    },
    {
      'title': 'Appointment Reminder',
      'body': 'Reminder: Upcoming appointment tomorrow with Dr. Michael Chang.',
      'time': '1 day ago',
      'type': 'info',
    },
    {
      'title': 'Appointment Cancelled',
      'body': 'Your appointment on Aug 20 has been cancelled successfully.',
      'time': '3 days ago',
      'type': 'error',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: _notifications.isEmpty
          ? const Center(
              child: Text(
                'No notifications available.',
                style: TextStyle(color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                final item = _notifications[index];
                final isSuccess = item['type'] == 'success';
                final isInfo = item['type'] == 'info';

                return Card(
                  margin: const EdgeInsets.only(bottom: 12.0),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: isSuccess
                          ? Colors.teal.shade100
                          : isInfo
                              ? Colors.blue.shade100
                              : Colors.red.shade100,
                      child: Icon(
                        isSuccess
                            ? Icons.check_circle_outline
                            : isInfo
                                ? Icons.info_outline
                                : Icons.cancel_outlined,
                        color: isSuccess
                            ? Colors.teal
                            : isInfo
                                ? Colors.blue
                                : Colors.red,
                      ),
                    ),
                    title: Text(
                      item['title']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(item['body']!),
                        const SizedBox(height: 6),
                        Text(
                          item['time']!,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}