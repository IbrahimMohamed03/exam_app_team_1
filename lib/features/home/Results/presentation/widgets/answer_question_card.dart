import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/home/Results/domain/entities/question_result_entity.dart';
import 'package:exam_app_team_1/features/home/Results/presentation/widgets/answer_option_tile.dart';
import 'package:flutter/material.dart';

class AnswerQuestionCard extends StatelessWidget {
  final int questionIndex;
  final QuestionResultDetailEntity question;

  const AnswerQuestionCard({
    super.key,
    required this.questionIndex,
    required this.question,
  });

  @override
  Widget build(BuildContext context) {
    final correctKeys = question.correctAnswer?.split(',') ?? [];
    final isSingleChoice = correctKeys.length <= 1;
    final isSkipped = question.selectedAnswers.isEmpty;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: AppColors.background,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Q${questionIndex + 1}. ${question.text}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            if (isSkipped) ...[
              const SizedBox(height: 6),
              const Text(
                UiStrings.NotAnswered,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.orange,
                ),
              ),
            ],
            const SizedBox(height: 14),
            ...question.answers.map((answer) {
              final isSelected = question.selectedAnswers.contains(answer.key);
              final isCorrectOption =
                  correctKeys.contains(answer.key) ||
                  question.correctAnswer == answer.key;

              return AnswerOptionTile(
                keyString: answer.key,
                optionText: answer.text,
                isSelected: isSelected,
                isCorrectOption: isCorrectOption,
                isSkipped: isSkipped,
                isSingleChoice: isSingleChoice,
              );
            }),
          ],
        ),
      ),
    );
  }
}
