import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar hanya tulisan Profile di tengah
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Center(
                child: const Text(
                  'Profile',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.pinkAccent,
                  ),
                ),
              ),
            ),

            // Konten profil dan lainnya dalam Expanded + SingleChildScrollView
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    // Profile Section
                    ListTile(
                      leading: const CircleAvatar(
                        radius: 30,
                        backgroundImage: AssetImage('assets/banner.png'),
                      ),
                      title: const Text(
                        'Zahra Diva Putri',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.pinkAccent,
                        ),
                      ),
                      subtitle: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Chip(
                            label: Text('Gold Member'),
                            backgroundColor: Colors.pinkAccent,
                            labelStyle: TextStyle(color: Colors.white),
                            padding: EdgeInsets.symmetric(horizontal: 6),
                          ),
                          SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text('225 Posts'),
                              Text('•'),
                              Text('590K Followers'),
                              Text('•'),
                              Text('18 Following'),
                            ],
                          )
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Membership Card
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.pink.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.pinkAccent),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            'Gold Member',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text('10900 Points'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // My Purchases Section
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.pink.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'My Purchases',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: const [
                              _PurchaseItem(
                                  icon: Icons.payment, label: 'To Pay'),
                              _PurchaseItem(
                                  icon: Icons.local_shipping, label: 'To Ship'),
                              _PurchaseItem(
                                  icon: Icons.inventory_2, label: 'To Receive'),
                              _PurchaseItem(
                                  icon: Icons.star_border, label: 'To Rate'),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Menu Items
                    const MenuItem(icon: Icons.person, label: 'My Account'),
                    const MenuItem(icon: Icons.settings, label: 'Settings'),
                    const MenuItem(icon: Icons.help_outline, label: 'Help'),
                    const MenuItem(icon: Icons.phone, label: 'Contact Us'),
                    const MenuItem(icon: Icons.logout, label: 'Log Out'),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PurchaseItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _PurchaseItem({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 28, color: Colors.white),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white)),
      ],
    );
  }
}

class MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const MenuItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.pinkAccent),
      title: Text(label, style: const TextStyle(color: Colors.pinkAccent)),
      onTap: () {
        // Tambahkan logika navigasi atau aksi di sini
      },
    );
  }
}
