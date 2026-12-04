import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/question_entity.dart';
import 'package:flutter/material.dart';

class AnswersReviewSheet extends StatelessWidget {
  final List<QuestionEntity> questions;
  final Map<String, List<String>> selectedAnswers;

  const AnswersReviewSheet({
    super.key,
    required this.questions,
    required this.selectedAnswers,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            UiStrings.Answers,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: questions.length,
              itemBuilder: (context, index) {
                final q = questions[index];
                final selected = selectedAnswers[q.id] ?? [];
                final isCorrect = selected.isNotEmpty &&
                    q.correct != null &&
                    selected.contains(q.correct);

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isCorrect ? AppColors.success : AppColors.error,
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            isCorrect
                                ? Icons.check_circle
                                : Icons.cancel,
                            color: isCorrect
                                ? AppColors.success
                                : AppColors.error,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Q${index + 1}. ${q.question}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ...q.answers.map((answer) {
                        final isUserChoice = selected.contains(answer.key);
                        final isRightChoice = q.correct == answer.key;

                        Color bg = Colors.transparent;
                        Color textCol = AppColors.textSecondary;

                        if (isRightChoice) {
                          bg = AppColors.success.withValues(alpha: 0.15);
                          textCol = AppColors.success;
                        } else if (isUserChoice && !isRightChoice) {
                          bg = AppColors.error.withValues(alpha: 0.15);
                          textCol = AppColors.error;
                        }

                        return Container(
                          margin: const EdgeInsets.only(top: 6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Text(
                                '${answer.key}. ',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: textCol,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  answer.answer,
                                  style: TextStyle(color: textCol),
                                ),
                              ),
                              if (isUserChoice)
                                const Icon(
                                  Icons.person_pin,
                                  size: 16,
                                  color: AppColors.primary,
                                ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
