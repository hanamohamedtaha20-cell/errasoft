import 'package:errasoft/features/home/data/model/provider_details.dart';
import 'package:flutter/material.dart';
import 'ProviderDetailsScreen.dart';


class ServiceProvidersScreen extends StatelessWidget {
  final String serviceName;

  const ServiceProvidersScreen({
    super.key,
    required this.serviceName,
  });

  final List<Map<String, dynamic>> providers = const [
    {
      'name': 'أحمد محمد',
      'photo': 'assets/images/worker1.jpg',
      'rating': 4.8,
      'reviews': 145,
      'experience': '8 سنين خبرة',
    },
    {
      'name': 'محمد علي',
      'photo': 'assets/images/worker2.jpg',
      'rating': 4.5,
      'reviews': 92,
      'experience': '5 سنين خبرة',
    },
    {
      'name': 'خالد حسن',
      'photo': 'assets/images/worker3.jpg',
      'rating': 4.9,
      'reviews': 210,
      'experience': '12 سنة خبرة',
    },
    {
      'name': 'ياسر إبراهيم',
      'photo': 'assets/images/worker4.jpg',
      'rating': 4.2,
      'reviews': 67,
      'experience': '6 سنين خبرة',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('$serviceName Providers'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: providers.length,
          itemBuilder: (context, index) {
            final provider = providers[index];

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: ListTile(
                leading: CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(provider['photo']),
                ),
                title: Text(
                  provider['name'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          '${provider['rating']} (${provider['reviews']} reviews)',
                        ),
                      ],
                    ),
                    Text(
                      provider['experience'],
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProviderDetailsScreen(
                        provider: ProviderDetails(
                          providerName: provider['name'],
                          providerPhoto: provider['photo'],
                          rating: provider['rating'],
                          reviews: provider['reviews'],
                          experience: provider['experience'],
                          serviceName: serviceName,
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
