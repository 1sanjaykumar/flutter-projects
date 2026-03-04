import 'dart:async';
import 'package:flutter/material.dart';

class PrescriptionProvider with ChangeNotifier {
  int _secondsLeft = 60;
  bool _isVerifying = false;
  Timer? _timer;

  int get secondsLeft => _secondsLeft;
  bool get isVerifying => _isVerifying;

  void startVerification() {
    _isVerifying = true;
    _secondsLeft = 60;
    notifyListeners();

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft > 0) {
        _secondsLeft--;
        notifyListeners();
      } else {
        _isVerifying = false;
        timer.cancel();
        notifyListeners();
      }
    });
  }

  void resetTimer() {
    _isVerifying = false;
    _secondsLeft = 60;
    _timer?.cancel();
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
