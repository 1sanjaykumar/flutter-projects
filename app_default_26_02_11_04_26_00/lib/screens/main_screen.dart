import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/order_provider.dart';
import '../providers/prescription_provider.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderProv = Provider.of<OrderProvider>(context);
    final presProv = Provider.of<PrescriptionProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('MediDash Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(onPressed: () => Navigator.pushReplacementNamed(context, '/login'), icon: const Icon(Icons.logout))
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildQuickActions(context, presProv),
            const SizedBox(height: 30),
            const Text("Order Status", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            _buildOrderStatusCard(orderProv),
            if (presProv.isVerifying) ...[
              const SizedBox(height: 30),
              _buildTimerCard(presProv),
            ]
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: orderProv.status == OrderStatus.idle ? () => orderProv.placeOrder() : null,
        backgroundColor: orderProv.status == OrderStatus.idle ? Colors.blue : Colors.grey,
        icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
        label: const Text("Quick Order", style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, PrescriptionProvider pres) {
    return Row(
      children: [
        Expanded(
          child: _actionCard(
            label: "Upload\nPrescription",
            icon: Icons.upload_file,
            color: Colors.blue.shade100,
            onTap: () {
              pres.startVerification();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Prescription uploaded! Verifying...")),
              );
            },
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: _actionCard(
            label: "Pharmacy\nNearby",
            icon: Icons.local_pharmacy,
            color: Colors.green.shade100,
            onTap: () {},
          ),
        ),
      ],
    );
  }

  Widget _actionCard({required String label, required IconData icon, required Color color, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Icon(icon, size: 40, color: Colors.black54),
            const SizedBox(height: 10),
            Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderStatusCard(OrderProvider order) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, spreadRadius: 2)],
      ),
      child: Column(
        children: [
          if (order.status == OrderStatus.idle)
            const Text("No active orders", style: TextStyle(color: Colors.grey)),
          if (order.status == OrderStatus.broadcasting) ...[
            const CircularProgressIndicator(),
            const SizedBox(height: 15),
            const Text("Broadcasting order to nearby pharmacies...", style: TextStyle(fontWeight: FontWeight.w500)),
          ],
          if (order.status == OrderStatus.accepted) ...[
            const Icon(Icons.check_circle, color: Colors.green, size: 50),
            const SizedBox(height: 10),
            Text("${order.acceptedShopName} accepted your order!", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () => order.confirmOrder(),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
              child: const Text("Confirm & Pay"),
            )
          ],
          if (order.status == OrderStatus.confirmed) ...[
            const Icon(Icons.delivery_dining, color: Colors.blue, size: 50),
            const SizedBox(height: 10),
            const Text("Order Confirmed! Delivery in 20 mins", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ],
      ),
    );
  }

  Widget _buildTimerCard(PrescriptionProvider pres) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Column(
        children: [
          const Text("Prescription Verification", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: pres.secondsLeft / 60,
                strokeWidth: 8,
                backgroundColor: Colors.orange.shade100,
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.orange),
              ),
              Text("${pres.secondsLeft}s", style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),
          const Text("Please wait, our pharmacist is reviewing the medicines.", textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
