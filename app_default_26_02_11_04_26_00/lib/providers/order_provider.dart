import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

enum OrderStatus { idle, broadcasting, accepted, confirmed }

class OrderProvider with ChangeNotifier {
  OrderStatus _status = OrderStatus.idle;
  String? _acceptedShopName;
  Timer? _broadcastTimer;
  
  OrderStatus get status => _status;
  String? get acceptedShopName => _acceptedShopName;

  void placeOrder() {
    _status = OrderStatus.broadcasting;
    _acceptedShopName = null;
    notifyListeners();

    // Simulation: 3-7 seconds mein koi shop accept karegi
    _broadcastTimer?.cancel();
    _broadcastTimer = Timer(Duration(seconds: Random().nextInt(4) + 3), () {
      _status = OrderStatus.accepted;
      final shops = ["Apollo Pharmacy", "City Medicos", "Wellness Forever", "Life Care Pharmacy"];
      _acceptedShopName = shops[Random().nextInt(shops.length)];
      notifyListeners();
    });
  }

  void resetOrder() {
    _status = OrderStatus.idle;
    _acceptedShopName = null;
    _broadcastTimer?.cancel();
    notifyListeners();
  }

  void confirmOrder() {
    _status = OrderStatus.confirmed;
    notifyListeners();
    
    // Reset back to idle after a delay for demo purposes
    Future.delayed(const Duration(seconds: 3), () {
       resetOrder();
    });
  }

  @override
  void dispose() {
    _broadcastTimer?.cancel();
    super.dispose();
  }
}
