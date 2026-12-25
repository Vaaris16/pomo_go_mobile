import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFc94942),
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
