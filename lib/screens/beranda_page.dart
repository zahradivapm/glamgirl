import 'package:flutter/material.dart';
import 'product_page.dart';
import 'cart_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.notifications_none,
                      color: Colors.pinkAccent),
                  Image.asset(
                    'assets/logoglam.png',
                    height: 40,
                  ),
                  IconButton(
                    icon: const Icon(Icons.shopping_bag_outlined,
                        color: Colors.pinkAccent),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const CartPage()),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Search Bar
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.pink.shade50,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search, color: Colors.pinkAccent),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text("Search Product",
                                style: TextStyle(color: Colors.grey)),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    height: 45,
                    width: 45,
                    decoration: BoxDecoration(
                      color: Colors.pink.shade50,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.tune, color: Colors.pinkAccent),
                  )
                ],
              ),
              const SizedBox(height: 16),

              // Banner
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 130,
                  color: Colors.pink.shade100,
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/banner.png',
                        height: 130,
                        width: 100,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          "Be Bold\nBe Glam\nBe You with Glam Girl",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Voucher Section
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  color: Colors.pink.shade50,
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Text(
                          "PAYDEALS up to 60% off\n+ VOUCHERS",
                          style: TextStyle(
                              color: Colors.pinkAccent,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text("SALE",
                            style: TextStyle(color: Colors.white)),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Category
              const Text("Category",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.pink)),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: ["All", "Makeup", "Skincare", "Parfume"]
                    .map((e) => Chip(
                          backgroundColor: Colors.pink.shade50,
                          label: Text(e),
                          labelStyle: const TextStyle(color: Colors.pink),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 16),

              // Flash Sale
              const Text("Flash Sale",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    flashItem(
                      context: context,
                      image: 'assets/product1.png',
                      name: 'Dior Rouge Dior Lipstick',
                      original: 'Rp 750.000',
                      discount: 'Rp 550.000',
                    ),
                    flashItem(
                      context: context,
                      image: 'assets/product2.png',
                      name: 'Natasha Denona Cheek',
                      original: 'Rp 450.000',
                      discount: 'Rp 350.000',
                    ),
                    flashItem(
                      context: context,
                      image: 'assets/product3.png',
                      name: 'Kaja Beauty Stamp',
                      original: 'Rp 315.000',
                      discount: 'Rp 255.000',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget flashItem({
    required BuildContext context,
    required String image,
    required String name,
    required String original,
    required String discount,
  }) {
    return GestureDetector(
      onTap: () {
        if (name == "Dior Rouge Dior Lipstick") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProductPage()),
          );
        } else {
          // kalau bukan Dior, tidak melakukan apa-apa
          debugPrint("Klik item $name, belum ada halaman detail.");
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.pink.shade50,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(image, height: 80),
                Positioned(
                  top: 0,
                  left: 0,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text("SALE",
                        style: TextStyle(color: Colors.white, fontSize: 10)),
                  ),
                ),
                const Positioned(
                  top: 0,
                  right: 0,
                  child: Icon(Icons.favorite_border, color: Colors.pink),
                )
              ],
            ),
            const SizedBox(height: 6),
            Text(name,
                style: const TextStyle(fontSize: 12),
                textAlign: TextAlign.center),
            const SizedBox(height: 4),
            Text(
              original,
              style: const TextStyle(
                decoration: TextDecoration.lineThrough,
                fontSize: 10,
                color: Colors.grey,
              ),
            ),
            Text(discount,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
