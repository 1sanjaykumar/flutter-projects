import 'package:flutter/material.dart';
import '../models/medicine.dart';

class MedicineGrid extends StatelessWidget {
  final List<Medicine> medicines;
  final Function(Medicine) onAdd;

  const MedicineGrid({
    super.key,
    required this.medicines,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: medicines.length,
      itemBuilder: (context, index) {
        final med = medicines[index];
        return Card(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                const Icon(Icons.medication, size: 40),
                const SizedBox(height: 10),
                Text(med.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(med.brand),
                const Spacer(),
                Text("₹${med.price}",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                ElevatedButton(
                  onPressed: () => onAdd(med),
                  child: const Text("Add"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
