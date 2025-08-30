import 'package:flutter/material.dart';
import 'checkout_page.dart'; // arahkan ke halaman checkout

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // biar clean
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Custom AppBar
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back,
                          color: Colors.pinkAccent),
                    ),
                    const Spacer(),
                    const Text(
                      "Cart",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.pinkAccent,
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.pink),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Zahra Diva",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black)),
                    SizedBox(height: 6),
                    Text("(+62) 813428889"),
                    SizedBox(height: 4),
                    Text("Pondok Indah Jakarta Selatan, 15342"),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              //Produk 1
              Container(
                decoration: BoxDecoration(
                  color: Colors.pink.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Image.asset("assets/product1.png", width: 70, height: 70),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Dior",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Colors.pinkAccent)),
                          Text("Rouge Dior Lipstick",
                              style: TextStyle(color: Colors.pinkAccent)),
                          Text("Rp 550.000",
                              style: TextStyle(color: Colors.pink)),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.remove, size: 20)),
                        const Text("1"),
                        IconButton(
                            onPressed: () {}, icon: Icon(Icons.add, size: 20)),
                      ],
                    )
                  ],
                ),
              ),

              //Produk 2
              Container(
                decoration: BoxDecoration(
                  color: Colors.pink.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Image.asset("assets/product8.png", width: 70, height: 70),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Yves Saint Laurent",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Colors.pinkAccent)),
                          Text("Touche Eclat Mesh Cushion",
                              style: TextStyle(color: Colors.pinkAccent)),
                          Text("Rp 990.000",
                              style: TextStyle(color: Colors.pinkAccent)),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.remove, size: 20)),
                        const Text("1"),
                        IconButton(
                            onPressed: () {}, icon: Icon(Icons.add, size: 20)),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 24),

              //Voucher
              TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(
                    Icons.confirmation_num_outlined,
                    color: Colors.pinkAccent,
                  ),
                  hintText: "Add voucher",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.pinkAccent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.pinkAccent),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                        const BorderSide(color: Colors.pinkAccent, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              //Ringkasan pembayaran
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("Items (2)"), Text("Rp 1.540.000")],
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("Total Diskon"), Text("Rp 240.000")],
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("Delivery"), Text("Rp 20.000")],
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("Tax"), Text("Rp 8.000")],
              ),
              const Divider(),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Total Payment",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text("Rp 1.328.000",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.pink,
                          fontSize: 16)),
                ],
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),

      //Tombol Checkout
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.pink.shade200,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CheckoutPage()),
            );
          },
          child: const Text(
            "Checkout",
            style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
