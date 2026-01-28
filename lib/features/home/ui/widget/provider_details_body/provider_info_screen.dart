import 'package:flutter/material.dart';
import 'package:errasoft/features/home/data/model/provider_details.dart';

class ProviderInfoSection extends StatelessWidget {
  final ProviderDetails provider;

  const ProviderInfoSection({
    super.key,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          provider.providerName,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.star, color: Colors.amber, size: 28),
            const SizedBox(width: 8),
            Text(
              '${provider.rating} (${provider.reviews} reviews)',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          provider.experience,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
