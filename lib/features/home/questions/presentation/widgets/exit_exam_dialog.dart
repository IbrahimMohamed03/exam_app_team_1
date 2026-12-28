import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ExitExamDialog extends StatelessWidget {
  const ExitExamDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        UiStrings.ExitExamTitle,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: const Text(UiStrings.ExitExamContent),
      actions: [
        TextButton(
          onPressed: () => context.pop(false),
          child: const Text(
            UiStrings.Cancel,
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
        ElevatedButton(
          onPressed: () => context.pop(true),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.error,
          ),
          child: const Text(
            UiStrings.Exit,
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}
