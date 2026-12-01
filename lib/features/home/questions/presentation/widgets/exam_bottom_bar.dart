import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/core/constants/ui_strings.dart';
import 'package:flutter/material.dart';

class ExamBottomBar extends StatelessWidget {
  final int currentIndex;
  final int totalQuestions;
  final bool isLoadingSubmit;
  final VoidCallback onBack;
  final VoidCallback onNext;

  const ExamBottomBar({
    super.key,
    required this.currentIndex,
    required this.totalQuestions,
    this.isLoadingSubmit = false,
    required this.onBack,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final isFirstQuestion = currentIndex == 0;
    final isLastQuestion = currentIndex == totalQuestions - 1;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          if (!isFirstQuestion)
            Expanded(
              child: SizedBox(
                height: 48,
                child: OutlinedButton(
                  onPressed: isLoadingSubmit ? null : onBack,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    UiStrings.Back,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            )
          else
            const Spacer(),

          if (!isFirstQuestion) const SizedBox(width: 16),

          Expanded(
            child: SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: isLoadingSubmit ? null : onNext,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: isLoadingSubmit
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        isLastQuestion ? UiStrings.Finish : UiStrings.Next,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
