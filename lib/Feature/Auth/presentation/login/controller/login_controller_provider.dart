import 'package:flutter/material.dart';

class LoginControllerProvider extends ChangeNotifier {
  bool visibilityOff = true; 

  void toggleVisibility() {
    visibilityOff = !visibilityOff; 
    notifyListeners(); 
  }
}
