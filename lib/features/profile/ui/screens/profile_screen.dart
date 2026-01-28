import 'package:flutter/material.dart';
import '../../../home/ui/widget/profile_item.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SizedBox(height: 20),

        /// Avatar
        const CircleAvatar(
          radius: 55,
          backgroundImage: NetworkImage(
            'https://i.pravatar.cc/300',
          ),
        ),

        const SizedBox(height: 12),

        /// Name
        const Text(
          'Hana Ahmed',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 4),
        /// Email
        const Text(
          'hana@email.com',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 15),

        /// Address
        ProfileItem(
          icon: Icons.home,
          title: 'My Address',
          subtitle: 'Building 12, Sunshine Compound',
          onTap: () {
            print('Address tapped');
          },
        ),

        const SizedBox(height: 5),

        /// Other Options
        ProfileItem(
          icon: Icons.edit,
          title: 'Edit Profile',
          onTap: () {},
        ),
        ProfileItem(
          icon: Icons.settings,
          title: 'Settings',
          onTap: () {},
        ),
        ProfileItem(
          icon: Icons.logout,
          title: 'Logout',
          onTap: () {},
        ),
      ],
    );
  }
}
