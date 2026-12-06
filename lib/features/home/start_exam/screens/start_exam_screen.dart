import 'package:exam_app_team_1/config/routing/args/exam_screen_arguments.dart';
import 'package:exam_app_team_1/config/routing/routes.dart';
import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/core/constants/media_query.dart';
import 'package:exam_app_team_1/features/home/start_exam/widgets/instruction_item.dart';
import 'package:exam_app_team_1/features/home/subject_exams/domain/entities/exam_entity.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class StartExamScreen extends StatelessWidget {
  final ExamEntity exam;
  final subjectName;
  final subjectIcon;

  const StartExamScreen({
    super.key,required this.exam,required this.subjectName,required this.subjectIcon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () => context.pop(),
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
                constraints: const BoxConstraints(),
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  size: 20,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 20),
              // Exam title and info
              Row(
                children: [
                 Image.network(subjectIcon,height: context.screenHeight*0.15,),

                  SizedBox(width: width * 0.025),

                  Expanded(
                    child: Text(
                      exam.title,
                      style: textTheme.headlineLarge?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    height: 20,
                    width: 1.5,
                    color: AppColors.border,
                  ),
                  Text(
                    "${exam.numberOfQuestions} ${UiStrings.Question}s",
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(
                color: AppColors.border,
                thickness: 0.8,
                height: 1,
              ),
              const SizedBox(height: 24),
              // Instructions section
              Text(
                UiStrings.Instructions,
                style: textTheme.headlineLarge?.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              

              SizedBox(height: height * 0.018),

              // Instructions
            Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: const [
                      InstructionItem(
                        text: 'Lorem ipsum dolor sit amet consectetur.',
                      ),
                      InstructionItem(
                        text: 'Lorem ipsum dolor sit amet consectetur.',
                      ),
                      InstructionItem(
                        text: 'Lorem ipsum dolor sit amet consectetur.',
                      ),
                      InstructionItem(
                        text: 'Lorem ipsum dolor sit amet consectetur.',
                      ),
                    ],
                  ),
                ),
              ),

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
                      // Navigate to exam questions screen
                    },
                    child: Text(
                      'Start',
                      style: textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onPrimary,
                        fontSize: width * 0.045,
                        fontWeight: FontWeight.w600,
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
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
