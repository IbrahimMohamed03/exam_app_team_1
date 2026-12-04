import 'package:exam_app_team_1/config/routing/args/exam_screen_arguments.dart';
import 'package:exam_app_team_1/config/routing/routes.dart';
import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/home/subject_exams/domain/entities/exam_entity.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class StartExamScreen extends StatelessWidget {
  final ExamEntity exam;
  final String subjectName;

  const StartExamScreen({
    super.key,
    required this.exam,
    required this.subjectName,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width =
                constraints.maxWidth > 600 ? 600.0 : constraints.maxWidth;
            final height = constraints.maxHeight;

            return Center(
              child: SizedBox(
                width: width,
                height: height,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.05,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: height * 0.025),
                      IconButton(
                        onPressed: () => context.pop(),
                        padding: EdgeInsets.zero,
                        alignment: Alignment.centerLeft,
                        constraints: const BoxConstraints(),
                        icon: Icon(
                          Icons.arrow_back_ios_new,
                          size: width * 0.065,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: height * 0.018),
                      // Exam title and level/questions
                      Row(
                        children: [
                          Text(
                            exam.title,
                            style: textTheme.headlineLarge?.copyWith(
                              fontSize: width * 0.05,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(
                              horizontal: width * 0.025,
                            ),
                            height: height * 0.035,
                            width: 2,
                            color: AppColors.border,
                          ),
                          Text(
                            "${exam.numberOfQuestions}${UiStrings.Question}s",
                            style: textTheme.bodyMedium?.copyWith(
                              fontSize: width * 0.045,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.025),
                      const Divider(
                        color: AppColors.border,
                        thickness: 1,
                        height: 1,
                      ),
                      SizedBox(height: height * 0.04),
                      // Instructions title
                      Text(
                        UiStrings.Instructions,
                        style: textTheme.headlineLarge?.copyWith(
                          fontSize: width * 0.055,
                        ),
                      ),
                      SizedBox(height: height * 0.018),
                      const Text(
                        UiStrings.LoremIpsum,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                      const Spacer(),
                      // Start button
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: height * 0.025,
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          height: height * 0.075,
                          child: ElevatedButton(
                            onPressed: () {
                              context.push(
                                Routes.examScreen,
                                extra: ExamScreenArgs(
                                  examId: exam.id,
                                  durationMinutes: exam.duration,
                                  examTitle: exam.title,
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Text(
                              UiStrings.Start,
                              style: textTheme.bodyLarge?.copyWith(
                                color: theme.colorScheme.onPrimary,
                                fontSize: width * 0.045,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
