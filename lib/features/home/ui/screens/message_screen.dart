import 'package:flutter/material.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final List<Map<String, String>> messages = [
      {
        'sender': 'Ali Ahmed',
        'message': 'Hello! How are you?',
        'time': '10:30 AM',
      },
      {
        'sender': 'Sara Mohamed',
        'message': 'Can we meet tomorrow?',
        'time': '9:15 AM',
      },
      {
        'sender': 'Omar Hassan',
        'message': 'Your order has been shipped.',
        'time': 'Yesterday',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: messages.length,
      itemBuilder: (context, index) {
        final msg = messages[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: CircleAvatar(
              child: Text(msg['sender']![0]),
            ),
            title: Text(msg['sender']!),
            subtitle: Text(msg['message']!),
            trailing: Text(
              msg['time']!,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            onTap: () {

              print('Tapped on ${msg['sender']}');
            },
          ),
        );
      },
    );
  }
}
