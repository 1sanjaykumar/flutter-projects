import 'package:flutter/material.dart';

class MedicineCard extends StatelessWidget {
  final String name;
  final String brand;
  final double price;

  const MedicineCard({
    super.key,
    required this.name,
    required this.brand,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.medication),
        title: Text(name),
        subtitle: Text(brand),
        trailing: Text("₹$price"),
      ),
    );
  }
}
