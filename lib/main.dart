import 'package:material_ui/material_ui.dart';

import 'splasch_screen.dart';
import 'pomo_screen.dart';

void main() {
  runApp(const PomoGoMobile());
}

class PomoGoMobile extends StatelessWidget {
  const PomoGoMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Pomo Go', home: PomoScreen());
  }
}
