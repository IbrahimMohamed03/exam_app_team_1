
import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/core/constants/media_query.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/home/subject_exams/domain/entities/exam_entity.dart';
import 'package:flutter/material.dart';

class ExamCard extends StatelessWidget {
  const ExamCard({
    super.key,
    required this.exam, required this.subjectIcon,
  });

  final ExamEntity exam;
  final String subjectIcon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 3,
      shadowColor: Colors.black.withOpacity(0.15),
      color: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(context.screenWidth * 0.03),
      ),
      child: Padding(
        padding: EdgeInsets.all(context.screenWidth * 0.04),
        child: Row(
          children: [
            // Exam Icon
  Image.network(
  subjectIcon,
  width: context.screenWidth * 0.13,
  height: context.screenHeight * 0.13,
  fit: BoxFit.contain,
  errorBuilder: (context, error, stackTrace) {
    return const Icon(
      Icons.image_not_supported,
      size: 40,
    );
  },
),

            SizedBox(width: context.screenWidth * 0.04),

            // Exam Information
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Duration
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          exam.title,
                          style: theme.textTheme.headlineLarge?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      Text(
                        '${exam.duration}${UiStrings.Minutes}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: context.screenHeight * 0.008),

                  // Number of Questions
                  Text(
                    '${exam.numberOfQuestions}${UiStrings.Question}s',
                    style: theme.textTheme.bodyMedium,
                  ),

                  SizedBox(height: context.screenHeight * 0.02),

                  // Subject
                  Text(
                    exam.active? "Active":"Not active",
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.subjectNameColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
