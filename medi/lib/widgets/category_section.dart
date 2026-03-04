import 'package:flutter/material.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'name': 'Medicines', 'icon': Icons.medication, 'color': Colors.blue},
      {'name': 'Wellness', 'icon': Icons.spa, 'color': Colors.green},
      {'name': 'Skincare', 'icon': Icons.face, 'color': Colors.pink},
      {'name': 'First Aid', 'icon': Icons.medical_services, 'color': Colors.red},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: categories.map((cat) {
        return Column(
          children: [
            Container(
              height: 64,
              width: 64,
              decoration: BoxDecoration(
                color: (cat['color'] as Color).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(cat['icon'] as IconData,
                  color: cat['color'] as Color),
            ),
            const SizedBox(height: 8),
            Text(cat['name'] as String),
          ],
        );
      }).toList(),
    );
  }
}
