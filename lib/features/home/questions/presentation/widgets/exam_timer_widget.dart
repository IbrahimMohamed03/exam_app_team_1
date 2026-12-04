import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:exam_app_team_1/core/constants/image_paths.dart';

class ExamTimerWidget extends StatelessWidget {
  final int remainingSeconds;

  const ExamTimerWidget({
    super.key,
    required this.remainingSeconds,
  });

  String _formatTime(int seconds) {
    if (seconds <= 0) return "00:00";
    final minutes = seconds ~/ 60;
    final remaining = seconds % 60;
    final minStr = minutes.toString().padLeft(2, '0');
    final secStr = remaining.toString().padLeft(2, '0');
    return "$minStr:$secStr";
  }

  @override
  Widget build(BuildContext context) {
    final isLowTime = remainingSeconds <= 60;
    final timerColor = isLowTime ? AppColors.error : AppColors.success;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          AssetImages.imageRang,
          width: 18,
          height: 18,
          color: timerColor,
        ),
        const SizedBox(width: 6),
        Text(
          _formatTime(remainingSeconds),
          style: TextStyle(
            color: timerColor,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}
