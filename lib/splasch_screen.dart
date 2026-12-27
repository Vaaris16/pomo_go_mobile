import 'package:material_ui/material_ui.dart';
import 'package:pomo_go_mobile/app_colors.dart';
import 'package:pomo_go_mobile/pomo_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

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
        MaterialPageRoute(builder: (context) => PomoScreen()),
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
            fontSize: 48,
            fontFamily: "Montserrat",
            fontWeight: FontWeight(900),
          ),
        ),
      ),
    );
  }
}
