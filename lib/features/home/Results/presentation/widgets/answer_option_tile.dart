import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AnswerOptionTile extends StatelessWidget {
  final String keyString;
  final String optionText;
  final bool isSelected;
  final bool isCorrectOption;
  final bool isSkipped;
  final bool isSingleChoice;

  const AnswerOptionTile({
    super.key,
    required this.keyString,
    required this.optionText,
    required this.isSelected,
    required this.isCorrectOption,
    this.isSkipped = false,
    required this.isSingleChoice,
  });

  @override
  Widget build(BuildContext context) {
    Color bg = AppColors.secondaryBackground;
    Color borderColor = AppColors.border;
    Color textColor = AppColors.textPrimary;
    Color iconColor = AppColors.disabledButton;

    if (isSkipped) {
      if (isCorrectOption) {
        bg = AppColors.orange.withValues(alpha: 0.12);
        borderColor = AppColors.orange;
        textColor = AppColors.orange;
        iconColor = AppColors.orange;
      }
    } else {
      if (isSelected && isCorrectOption) {
        bg = AppColors.success.withValues(alpha: 0.12);
        borderColor = AppColors.success;
        textColor = AppColors.success;
        iconColor = AppColors.success;
      } else if (isSelected && !isCorrectOption) {
        bg = AppColors.error.withValues(alpha: 0.12);
        borderColor = AppColors.error;
        textColor = AppColors.error;
        iconColor = AppColors.error;
      } else if (!isSelected && isCorrectOption) {
        bg = AppColors.success.withValues(alpha: 0.12);
        borderColor = AppColors.success;
        textColor = AppColors.success;
        iconColor = AppColors.success;
      }
    }

    final IconData iconData = isSelected
        ? (isSingleChoice ? Icons.radio_button_checked : Icons.check_box)
        : (isSingleChoice
            ? Icons.radio_button_unchecked
            : Icons.check_box_outline_blank);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: borderColor,
          width: (isCorrectOption || isSelected) ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            iconData,
            color: iconColor,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              optionText,
              style: TextStyle(
                fontSize: 15,
                fontWeight: isSelected || isCorrectOption
                    ? FontWeight.bold
                    : FontWeight.normal,
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
