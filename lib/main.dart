import 'package:material_ui/material_ui.dart';
import 'package:pomo_go_mobile/timer_settings.dart';

import 'splasch_screen.dart';

void main() {
  runApp(PomoGoMobile());
}

class PomoGoMobile extends StatelessWidget {
  PomoGoMobile({super.key});
  final TimerSettings timerSettings = TimerSettings();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pomo Go',
      home: SplashScreen(timerSettings: TimerSettings()),
    );
  }
}
