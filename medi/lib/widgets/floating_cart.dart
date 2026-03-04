import 'package:flutter/material.dart';

class FloatingCart extends StatelessWidget {
  final int cartCount;
  final bool needsPrescription;

  const FloatingCart({
    super.key,
    required this.cartCount,
    required this.needsPrescription,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      height: 60,
      decoration: BoxDecoration(
        color: needsPrescription ? Colors.orange : Colors.black,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Text(
          'Cart: $cartCount items',
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
