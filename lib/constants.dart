import 'package:flutter/material.dart';

class AppConstants {
  static const String appTitle = 'Dice Roller';
  
  // Asset Paths
  static const String diceImagePrefix = 'assets/images/dice';
  static const String diceImageExtension = '.png';
  
  static String getDiceImage(int value) => '$diceImagePrefix$value$diceImageExtension';

  // Colors (Material 3 will handle most, but we can define custom ones if needed)
  static const Color primaryColor = Colors.deepPurple;

  // Strings
  static const String chooseDice = 'Choose Number of Dice';
  static const String oneDie = '1 Die';
  static const String twoDice = '2 Dice';
  static const String rollDice = 'Roll Dice';
  static const String reset = 'Reset';
  static const String back = 'Back';
}
