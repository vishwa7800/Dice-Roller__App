import 'dart:math';
import 'package:flutter/material.dart';

class DiceController extends ChangeNotifier {
  int _dice1 = 1;
  int _dice2 = 1;
  bool _isRolling = false;

  int get dice1 => _dice1;
  int get dice2 => _dice2;
  bool get isRolling => _isRolling;

  final Random _random = Random();

  void rollSingle() async {
    if (_isRolling) return;
    
    _isRolling = true;
    notifyListeners();

    // Simulate animation delay
    await Future.delayed(const Duration(milliseconds: 600));

    _dice1 = _random.nextInt(6) + 1;
    _isRolling = false;
    notifyListeners();
  }

  void rollDouble() async {
    if (_isRolling) return;

    _isRolling = true;
    notifyListeners();

    // Simulate animation delay
    await Future.delayed(const Duration(milliseconds: 600));

    _dice1 = _random.nextInt(6) + 1;
    _dice2 = _random.nextInt(6) + 1;
    _isRolling = false;
    notifyListeners();
  }

  void reset() {
    _dice1 = 1;
    _dice2 = 1;
    _isRolling = false;
    notifyListeners();
  }

  String get singleResultMessage => 'You rolled $_dice1!';

  String get doubleResultMessage {
    int sum = _dice1 + _dice2;
    if (_dice1 == 1 && _dice2 == 1) return 'Snake Eyes!';
    if (sum == 7) return 'Lucky Seven!';
    if (_dice1 == 6 && _dice2 == 6) return 'Double Six!';
    return 'Roll Again!';
  }
}
