import 'package:material_ui/material_ui.dart';
import 'package:pomo_go_mobile/app_colors.dart';

import 'dart:async';

class PomoScreen extends StatefulWidget {
  const PomoScreen({super.key});

  @override
  State<PomoScreen> createState() => PomoScreenState();
}

enum PomoState { work, rest }

enum TimerState { pause, running }

class PomoScreenState extends State<PomoScreen> {
  static const int workDuration = 25 * 60;
  static const int restDuration = 15 * 60;

  int seconds = workDuration;

  Timer? timer;

  PomoState pomoState = PomoState.work;
  TimerState timerState = TimerState.pause;

  void startTimer() {
    if (timer != null) return;

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds > 1) {
        setState(() => seconds--);
      } else {
        timer.cancel();
        this.timer = null;
        setState(() {
          if (pomoState == PomoState.work) {
            pomoState = PomoState.rest;
            seconds = restDuration;
          } else {
            pomoState = PomoState.work;
            seconds = workDuration;
          }
        });
        startTimer();
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void toggleTimer() {
    if (timerState == TimerState.running) {
      timer?.cancel();
      timer = null;

      setState(() {
        timerState = TimerState.pause;
      });
    } else {
      setState(() {
        timerState = TimerState.running;
      });

      startTimer();
    }
  }

  @override
  Widget build(BuildContext context) {
    final mins = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');

    final pomoColor = switch (pomoState) {
      PomoState.work => AppColors.red,
      PomoState.rest => AppColors.green,
    };

    return Scaffold(
      backgroundColor: pomoColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$mins:$secs',
              style: TextStyle(
                fontFamily: "Montserrat",
                fontSize: 100,
                letterSpacing: 5,
                color: AppColors.foreground,
                fontWeight: FontWeight.w900,
              ),
            ),

            FilledButton(
              onPressed: toggleTimer,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.foreground,
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
              child: Text(
                "stop",
                style: TextStyle(
                  fontFamily: "Montserrat",
                  fontSize: 27,
                  color: Colors.black,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
