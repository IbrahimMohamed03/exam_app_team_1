import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/home/Results/domain/entities/answer_option_results_entity.dart';
import 'package:exam_app_team_1/features/home/Results/presentation/widgets/answer_question_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/exam_result_entity.dart';

class AnswersScreen extends StatelessWidget {
  final ExamResultDetailEntity result;

  const AnswersScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.textPrimary,
            size: 18,
          ),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          UiStrings.Answers,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: result.questions.isEmpty
          ? const Center(
              child: Text(
                'No detailed answers available.',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              itemCount: result.questions.length,
              itemBuilder: (context, index) {
                final question = result.questions[index];
                return AnswerQuestionCard(
                  questionIndex: index,
                  question: question,
                );
              },
            ),
    );
  }
}
