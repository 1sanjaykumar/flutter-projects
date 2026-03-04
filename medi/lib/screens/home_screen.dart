import 'package:flutter/material.dart';
import '../models/medicine.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/category_section.dart';
import '../widgets/medicine_grid.dart';
import '../widgets/floating_cart.dart';
import '../widgets/bottom_nav.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int cartCount = 0;
  bool needsPrescription = false;

  final List<Medicine> medicines = [
    Medicine(
        id: 1,
        name: 'Paracetamol 650mg',
        brand: 'Dolo',
        price: 30,
        isPrescribed: true,
        eta: '10 mins',
        discount: '10% OFF'),
    Medicine(
        id: 2,
        name: 'Vitamin C Tablets',
        brand: 'Limcee',
        price: 25,
        isPrescribed: false,
        eta: '12 mins',
        discount: '5% OFF'),
    Medicine(
        id: 3,
        name: 'Digene Gel',
        brand: 'Abbott',
        price: 120,
        isPrescribed: false,
        eta: '8 mins',
        discount: ''),
    Medicine(
        id: 4,
        name: 'Amoxicillin 500mg',
        brand: 'Cipla',
        price: 85,
        isPrescribed: true,
        eta: '12 mins',
        discount: '20% OFF'),
  ];

  void addToCart(Medicine med) {
    setState(() {
      cartCount++;
      if (med.isPrescribed) needsPrescription = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: CustomScrollView(
        slivers: [
          const AppBarWidget(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const CategorySection(),
                  const SizedBox(height: 24),
                  MedicineGrid(
                    medicines: medicines,
                    onAdd: addToCart,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const BottomNav(),
      floatingActionButton: cartCount > 0
          ? FloatingCart(
        cartCount: cartCount,
        needsPrescription: needsPrescription,
      )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
