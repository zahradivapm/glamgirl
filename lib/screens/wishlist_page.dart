import 'package:flutter/material.dart';
import 'cart_page.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  final List<Map<String, dynamic>> wishlistItems = const [
    {
      'image': 'assets/product4.png',
      'brand': 'Dior',
      'name': 'Addict Shine Refillable Lipstick',
      'price': 'Rp 750.000',
      'rating': 5,
    },
    {
      'image': 'assets/product5.png',
      'brand': 'Make Up For Ever',
      'name': 'Addict Shine Refillable Lipstick',
      'price': 'Rp 590.000',
      'rating': 4,
    },
    {
      'image': 'assets/product6.png',
      'brand': 'Dior',
      'name': 'Backstage Glow Face Palette',
      'price': 'Rp 750.000',
      'rating': 5,
    },
    {
      'image': 'assets/product7.png',
      'brand': 'Rare Beauty',
      'name': 'Positive Silky Touch Highlighter',
      'price': 'Rp 450.000',
      'rating': 4,
    },
    {
      'image': 'assets/product8.png',
      'brand': 'Yves Saint Laurent',
      'name': 'Touche Eclat Mesh Cushion',
      'price': 'Rp 990.000',
      'rating': 4,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Wishlist',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.pinkAccent,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              icon: const Icon(Icons.shopping_bag_outlined,
                  color: Colors.pinkAccent),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CartPage()),
                );
              },
            ),
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: wishlistItems.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = wishlistItems[index];
          return ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: Image.asset(item['image'], width: 50, height: 50),
            title: Text(
              item['brand'],
              style: const TextStyle(
                color: Colors.pinkAccent,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.pinkAccent,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item['price'],
                  style: const TextStyle(color: Colors.black87),
                ),
                const SizedBox(height: 6),
                Row(
                  children: List.generate(5, (i) {
                    return Icon(
                      i < item['rating'] ? Icons.star : Icons.star_border,
                      color: Colors.amber,
                      size: 16,
                    );
                  }),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
