import 'package:flutter/material.dart';
import 'cart_page.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade100, // full background pink
      body: SafeArea(
        child: Column(
          children: [
            // Custom AppBar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 42),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context); // kembali ke BerandaPage
                    },
                    child:
                        const Icon(Icons.arrow_back, color: Colors.pinkAccent),
                  ),
                  const Icon(Icons.favorite_border, color: Colors.pinkAccent),
                ],
              ),
            ),

            // Konten scrollable
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Gambar Produk
                    Center(
                      child: Image.asset(
                        "assets/product1.png",
                        height: 200,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Card putih isi detail produk
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(24),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Dior",
                            style: TextStyle(
                              color: Colors.pinkAccent,
                            ),
                          ),
                          const Text(
                            "Rouge Dior Lipstick",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.pinkAccent,
                            ),
                          ),
                          const SizedBox(height: 8),

                          // Harga
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.pink.shade50,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text("Rp 550.000",
                                style: TextStyle(
                                    color: Colors.pinkAccent,
                                    fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(height: 8),

                          // Rating
                          const Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber),
                              Icon(Icons.star, color: Colors.amber),
                              Icon(Icons.star, color: Colors.amber),
                              Icon(Icons.star, color: Colors.amber),
                              Icon(Icons.star_border, color: Colors.amber),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // Warna pilihan
                          Row(
                            children: [
                              Colors.red.shade700,
                              Colors.pink.shade200,
                              Colors.red,
                              Colors.purple.shade200,
                              Colors.pink,
                              Colors.purpleAccent,
                            ]
                                .map((c) => Container(
                                      margin: const EdgeInsets.only(right: 8),
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color: c,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                    ))
                                .toList(),
                          ),
                          const SizedBox(height: 16),

                          const Text("Description",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.pink)),
                          const SizedBox(height: 6),
                          const Text(
                            "Dior iconic lipstick, now reimagined in an enhanced formula that lasts up to 16 hours, delivers true color payoff with a comfortable, weightless feel.",
                            style: TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(height: 24),

                          // Tombol checkout
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.pink.shade200,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => const CartPage()),
                                );
                              },
                              child: Text(
                                "Checkout",
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          )
                        ],
                      ),
                    )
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
