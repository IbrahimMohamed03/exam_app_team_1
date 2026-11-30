
import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/core/constants/media_query.dart';
import 'package:flutter/material.dart';

class InstructionItem extends StatelessWidget {
  final String text;

  const InstructionItem({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = context.screenWidth;

    return Padding(
      padding: EdgeInsets.only(
        bottom: context.screenHeight * 0.012,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: width * 0.011,
            ),
            child: Icon(
              Icons.circle,
              size: width * 0.01,
              color: AppColors.textSecondary,
            ),
          ),

          SizedBox(width: width * 0.025),

          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
                fontSize: width * 0.02,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
