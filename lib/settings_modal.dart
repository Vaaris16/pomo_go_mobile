import 'package:material_ui/material_ui.dart';
import 'package:pomo_go_mobile/app_colors.dart';
import 'package:pomo_go_mobile/timer_settings.dart';
import 'package:pomo_go_mobile/pomo_screen.dart';

class SettingsSheet extends StatefulWidget {
  final TimerSettings timerSettings;
  final PomoState pomoState;
  final VoidCallback onSave;
  const SettingsSheet({
    super.key,
    required this.timerSettings,
    required this.pomoState,
    required this.onSave,
  });

  @override
  State<SettingsSheet> createState() => SettingsSheetState();
}

class SettingsSheetState extends State<SettingsSheet> {
  int minutes = 25;
  int seconds = 0;

  late final restController = TextEditingController(
    text: widget.timerSettings.minutesRest.toString(),
  );
  late final workController = TextEditingController(
    text: widget.timerSettings.minutesWork.toString(),
  );

  void saveSettings() {
    final work = int.tryParse(workController.text);
    final rest = int.tryParse(restController.text);

    if (work == null || rest == null || work <= 0 || rest <= 0) {
      return;
    }

    widget.timerSettings.changeUpdate(work, rest);
    widget.onSave();
    Navigator.pop(context, true);
  }

  void resetSettings() {
    restController.text = "10";
    workController.text = "25";
  }

  @override
  void dispose() {
    restController.dispose();
    workController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.all(24),
      width: screenW,
      color: widget.pomoState == PomoState.work
          ? AppColors.red
          : AppColors.green,
      child: Column(
        spacing: 7,
        mainAxisSize: MainAxisSize.min,
        children: [
          durationField(workController, widget.pomoState, "Work Time"),
          durationField(restController, widget.pomoState, "Rest Time"),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              resetFields(resetSettings: resetSettings),
              saveSettingsButton(saveSettings: saveSettings),
            ],
          ),
        ],
      ),
    );
  }
}

Widget resetFields({required VoidCallback resetSettings}) {
  return TextButton(
    onPressed: resetSettings,
    child: Text(
      "Reset settings",
      style: TextStyle(
        color: AppColors.foreground,
        fontFamily: "Montserrat",
        fontWeight: FontWeight.w900,
        fontSize: 16,
      ),
    ),
  );
}

Widget saveSettingsButton({required VoidCallback saveSettings}) {
  return FilledButton(
    onPressed: saveSettings,
    style: FilledButton.styleFrom(
      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 25),
      backgroundColor: AppColors.foreground,
    ),
    child: Text(
      "Save",
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        fontFamily: "Montserrat",
        color: Colors.black,
      ),
    ),
  );
}

Widget durationField(
  TextEditingController durationController,
  PomoState pomoState,
  String label,
) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 0, vertical: 12),
    decoration: BoxDecoration(
      border: Border(
        bottom: BorderSide(color: AppColors.foreground, width: 0.25),
      ),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: "Montserrat",
            fontWeight: FontWeight.w700,
            color: AppColors.foreground,
            fontSize: 16,
          ),
        ),
        SizedBox(
          width: 95,
          child: TextField(
            controller: durationController,
            style: TextStyle(
              color: AppColors.foreground,
              fontFamily: "Montserrat",
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
            decoration: InputDecoration(
              isDense: true,
              contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              filled: true,
              fillColor: pomoState == PomoState.work
                  ? AppColors.darkRedWork
                  : AppColors.darkGreenRest,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(50),
              ),
              suffix: Padding(
                padding: EdgeInsets.only(left: 3),
                child: Text(
                  "min",
                  style: TextStyle(
                    color: AppColors.foreground,
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
