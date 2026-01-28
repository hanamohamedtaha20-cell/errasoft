import 'package:flutter/material.dart';

class RequestScreen extends StatelessWidget {
  const RequestScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final List<Map<String, String>> requests = [
      {
        'title': 'Maintenance Request',
        'date': 'Jan 23, 2026',
        'status': 'Pending',
      },
      {
        'title': 'Delivery Request',
        'date': 'Jan 20, 2026',
        'status': 'Completed',
      },
      {
        'title': 'New Connection Request',
        'date': 'Jan 18, 2026',
        'status': 'In Progress',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: requests.length,
      itemBuilder: (context, index) {
        final request = requests[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: const Icon(Icons.request_page),
            title: Text(request['title']!),
            subtitle: Text('Date: ${request['date']}'),
            trailing: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: request['status'] == 'Completed'
                    ? Colors.green
                    : request['status'] == 'Pending'
                    ? Colors.orange
                    : Colors.blue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                request['status']!,
                style: const TextStyle(color: Colors.white),
              ),
            ),
            onTap: () {

              print('Tapped on ${request['title']}');
            },
          ),
        );
      },
    );
  }
}
