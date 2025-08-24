import 'package:flutter/material.dart';

class SwitchProvider with ChangeNotifier {
  bool check1 = false;
  bool check2 = true;
  bool check3 = true;
  bool check4 = false;

  void toggleSwitch1(){
    check1 = !check1;
    notifyListeners();
  }
  void toggleSwitch2(){
    check2 = !check2;
    notifyListeners();
  }
  void toggleSwitch3(){
    check3 = !check3;
    notifyListeners();
  }
  void toggleSwitch4(){
    check4 = !check4;
    notifyListeners();
  }

}