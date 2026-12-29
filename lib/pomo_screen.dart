import 'package:material_ui/material_ui.dart';
import 'package:pomo_go_mobile/app_colors.dart';
import 'package:pomo_go_mobile/settings_modal.dart';
import 'package:pomo_go_mobile/timer_settings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
  int get workDuration => widget.timerSettings.minutesWork * 60;
  int get restDuration => widget.timerSettings.minutesRest * 60;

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
                    borderRadius: BorderRadius.circular(50.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    vertical: 10.h,
                    horizontal: 20.w,
                  ),
                  child: Text(
                    pomoState == PomoState.work ? "WORK" : "REST",
                    style: TextStyle(
                      color: AppColors.foreground,
                      letterSpacing: 3,
                      fontWeight: FontWeight.w900,
                      fontSize: 12.sp,
                    ),
                  ),
                ),
                Text(
                  '$mins:$secs',
                  style: TextStyle(
                    fontSize: 110.sp,
                    color: AppColors.foreground,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                FilledButton(
                  onPressed: toggleTimer,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.foreground,
                    padding: EdgeInsets.symmetric(
                      horizontal: 45.w,
                      vertical: 11.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                  ),
                  child: Text(
                    timerState == TimerState.running ? "Stop" : "Start",
                    style: TextStyle(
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
            bottom: 40.h,
            child: Center(
              child: FilledButton(
                onPressed: () => {
                  showModalBottomSheet(
                    context: (context),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.vertical(
                        top: Radius.circular(25.r),
                      ),
                    ),
                    backgroundColor: pomoState == PomoState.work
                        ? AppColors.red
                        : AppColors.green,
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
                  padding: EdgeInsets.symmetric(
                    vertical: 12.h,
                    horizontal: 25.w,
                  ),
                  backgroundColor: pomoState == PomoState.work
                      ? AppColors.darkRedWork
                      : AppColors.darkGreenRest,
                ),
                child: Text(
                  "Settings",
                  style: TextStyle(
                    color: AppColors.foreground,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
