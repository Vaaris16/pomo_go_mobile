import 'package:material_ui/material_ui.dart';
import 'package:pomo_go_mobile/app_colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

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
