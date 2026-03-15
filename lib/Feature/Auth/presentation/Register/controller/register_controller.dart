import 'package:flutter/foundation.dart';

class RegisterController extends ChangeNotifier {
  bool visibilityOff = true;
  bool value = false;

  void toggleVisibility() {
    visibilityOff = !visibilityOff;
    notifyListeners();
  }

  void toggleCheckBox() {
    value = !value;
    notifyListeners();
  }
}
