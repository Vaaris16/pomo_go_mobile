import 'package:material_ui/material_ui.dart';
import 'package:pomo_go_mobile/app_colors.dart';
import 'package:pomo_go_mobile/settings_modal.dart';
import 'package:pomo_go_mobile/timer_settings.dart';

import 'dart:async';

class PomoScreen extends StatefulWidget {
  final TimerSettings timerSettings;
  const PomoScreen({super.key, required this.timerSettings});

  @override
  State<PomoScreen> createState() => PomoScreenState();
}

enum PomoState { work, rest }

enum TimerState { pause, running }

class PomoScreenState extends State<PomoScreen> {
  int get workDuration => widget.timerSettings.minutesWork * 1;
  int get restDuration => widget.timerSettings.minutesRest * 1;

  late int seconds;

  @override
  void initState() {
    super.initState();
    seconds = workDuration;
  }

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

    final pomoBgColor = switch (pomoState) {
      PomoState.work => AppColors.red,
      PomoState.rest => AppColors.green,
    };

    final pomoIndicatorColor = switch (pomoState) {
      PomoState.work => AppColors.indicatorWork,
      PomoState.rest => AppColors.indicatorRest,
    };

    return Scaffold(
      backgroundColor: pomoBgColor,
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: pomoIndicatorColor,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 7, horizontal: 20),
                  child: Text(
                    pomoState == PomoState.work ? "WORK" : "REST",
                    style: TextStyle(
                      color: AppColors.foreground,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w900,
                      fontSize: 12,
                    ),
                  ),
                ),
                Text(
                  '$mins:$secs',
                  style: TextStyle(
                    fontFamily: "Montserrat",
                    fontSize: 100,
                    color: AppColors.foreground,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                FilledButton(
                  onPressed: toggleTimer,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.foreground,
                    padding: EdgeInsets.symmetric(horizontal: 45, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  child: Text(
                    timerState == TimerState.running ? "Stop" : "Start",
                    style: TextStyle(
                      fontFamily: "Montserrat",
                      fontSize: 18,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 0,
            left: 0,
            bottom: 40,
            child: Center(
              child: FilledButton(
                onPressed: () => {
                  showModalBottomSheet(
                    context: (context),
                    builder: (context) => SettingsSheet(
                      timerSettings: widget.timerSettings,
                      pomoState: pomoState,
                      onSave: () {
                        setState(() {
                          seconds = pomoState == PomoState.work
                              ? workDuration
                              : restDuration;
                        });
                      },
                    ),
                  ),
                },
                style: FilledButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
                  backgroundColor: pomoState == PomoState.work
                      ? AppColors.darkRedWork
                      : AppColors.darkGreenRest,
                ),
                child: Text("Settings", style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
