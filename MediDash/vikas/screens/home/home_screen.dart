import 'package:flutter/material.dart';
import '../../routes/app_routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int cartCount = 0;
  bool needsPrescription = false;

  final List<Map<String, dynamic>> medicines = [
    {
      'id': 1,
      'name': 'Paracetamol 650mg',
      'brand': 'Dolo',
      'price': 30,
      'isPrescribed': true,
      'eta': '10 mins',
      'discount': '10% OFF'
    },
    {
      'id': 2,
      'name': 'Vitamin C Tablets',
      'brand': 'Limcee',
      'price': 25,
      'isPrescribed': false,
      'eta': '12 mins',
      'discount': '5% OFF'
    },
    {
      'id': 3,
      'name': 'Digene Gel',
      'brand': 'Abbott',
      'price': 120,
      'isPrescribed': false,
      'eta': '8 mins',
      'discount': ''
    },
    {
      'id': 4,
      'name': 'Amoxicillin 500mg',
      'brand': 'Cipla',
      'price': 85,
      'isPrescribed': true,
      'eta': '12 mins',
      'discount': '20% OFF'
    },
  ];

  void addToCart(Map<String, dynamic> med) {
    setState(() {
      cartCount++;
      if (med['isPrescribed']) needsPrescription = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${med['name']} added to cart'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("MediDash"),
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.upload);
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: medicines.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            final med = medicines[index];

            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(
                      child: Center(
                        child: Icon(Icons.medication, size: 40),
                      ),
                    ),
                    Text(
                      med['name'],
                      maxLines: 2,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      med['brand'],
                      style: const TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "₹${med['price']}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add_circle,
                              color: Colors.teal),
                          onPressed: () => addToCart(med),
                        )
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: cartCount > 0
          ? FloatingActionButton.extended(
        onPressed: () {
          if (needsPrescription) {
            Navigator.pushNamed(context, AppRoutes.upload);
          }
        },
        label: Text("Cart ($cartCount)"),
      )
          : null,
    );
  }
}
