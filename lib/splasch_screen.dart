import 'package:material_ui/material_ui.dart';
import 'package:pomo_go_mobile/app_colors.dart';
import 'package:pomo_go_mobile/pomo_screen.dart';
import 'package:pomo_go_mobile/timer_settings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  final TimerSettings timerSettings;
  const SplashScreen({super.key, required this.timerSettings});

  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => PomoScreen(timerSettings: widget.timerSettings),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.red,
      body: Center(
        child: Text(
          "Pomo-Go",
          style: TextStyle(
            color: Colors.white,
            fontSize: 48.sp,
            fontWeight: FontWeight(900),
          ),
        ),
      ),
    );
  }
}
