import 'package:material_ui/material_ui.dart';
import 'package:pomo_go_mobile/app_colors.dart';

import 'dart:async';

class PomoScreen extends StatefulWidget {
  const PomoScreen({super.key});

  @override
  State<PomoScreen> createState() => PomoScreenState();
}

enum PomoState { work, rest }

class PomoScreenState extends State<PomoScreen> {
  static const int workDuration = 25 * 60;
  static const int restDuration = 15 * 60;

  int seconds = workDuration;

  Timer? timer;

  PomoState pomoState = PomoState.work;

  void startTimer() {
    if (timer != null || seconds == 0) return;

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

  @override
  void initState() {
    super.initState();
    startTimer();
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
        child: Text(
          '$mins:$secs',
          style: TextStyle(
            fontFamily: "Montserrat",
            fontSize: 100,
            letterSpacing: 5,
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}
