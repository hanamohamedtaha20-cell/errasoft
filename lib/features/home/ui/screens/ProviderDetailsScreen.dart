import 'package:errasoft/features/home/data/model/provider_details.dart';
import 'package:flutter/material.dart';
import '../widget/provider_details_body/Book Now Button.dart';
import '../widget/provider_details_body/Provider Header Image.dart';
import '../widget/provider_details_body/provider_info_screen.dart';

class ProviderDetailsScreen extends StatelessWidget {
final ProviderDetails provider;
  const ProviderDetailsScreen({
    super.key, required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(provider.providerName),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ProviderHeaderImage(
              imagePath: provider.providerPhoto,
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [ProviderInfoSection(
                  provider: provider,
                ),

                const SizedBox(height: 30),

                  const Text(
                    'About Me',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Professional and reliable technician with many years of experience. I provide high-quality service with attention to detail and customer satisfaction guarantee.',
                    style: TextStyle(fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 30),

                  const Text(
                    'Services Provided',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  _buildServiceItem('Installation & Repair'),
                  _buildServiceItem('Emergency Service 24/7'),
                  _buildServiceItem('Maintenance Contracts'),

                  const SizedBox(height: 40),

                BookNowButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Booking ${provider.providerName} for ${provider
                                .serviceName}...',
                          ),
                        ),
                      );
                    }
                    )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}