import 'package:flutter/foundation.dart';

class TimerSettings extends ChangeNotifier {
  int minutesWork = 25;
  int minutesRest = 10;

  void changeUpdate(int newMinWork, int newMinRest) {
    minutesWork = newMinWork;
    minutesRest = newMinRest;
    notifyListeners();
  }
}
