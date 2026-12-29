import 'package:material_ui/material_ui.dart';
import 'package:pomo_go_mobile/timer_settings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'splasch_screen.dart';

void main() {
  runApp(PomoGoMobile());
}

class PomoGoMobile extends StatelessWidget {
  PomoGoMobile({super.key});
  final TimerSettings timerSettings = TimerSettings();

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(402.0, 874.0),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(fontFamily: "Montserrat"),
          title: 'Pomo Go',
          home: SplashScreen(timerSettings: TimerSettings()),
        );
      },
    );
  }
}
