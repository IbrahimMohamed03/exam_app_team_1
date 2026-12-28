import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/answer_entity.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/question_entity.dart';
import 'package:flutter/material.dart';

class ExamAnswerTile extends StatelessWidget {
  final AnswerEntity answer;
  final bool isSelected;
  final QuestionType questionType;
  final VoidCallback onTap;

  const ExamAnswerTile({
    super.key,
    required this.answer,
    required this.isSelected,
    required this.questionType,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.bottomBarSelectedColor
              : AppColors.secondaryBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            if (questionType == QuestionType.singleChoice)
              Radio<bool>(
                value: true,
                groupValue: isSelected ? true : null,
                onChanged: (_) => onTap(),
                activeColor: AppColors.primary,
              )
            else
              Checkbox(
                value: isSelected,
                onChanged: (_) => onTap(),
                activeColor: AppColors.primary,
              ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                answer.answer,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
