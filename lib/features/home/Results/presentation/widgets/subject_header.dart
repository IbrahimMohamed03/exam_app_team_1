import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class SubjectHeader extends StatelessWidget {
  final String title;

  const SubjectHeader({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}
