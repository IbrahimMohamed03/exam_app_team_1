import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/core/constants/media_query.dart';
import 'package:exam_app_team_1/features/home/subject_exams/presentation/widgets/subject_exams_bloc_builder.dart';
import 'package:flutter/material.dart';

class SubjectExamsScreen extends StatelessWidget {
  const SubjectExamsScreen({
    super.key,
    required this.subjectName, required this.subjectIcon,
  });

  final String subjectName;
  final String subjectIcon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          subjectName,
          style: theme.appBarTheme.titleTextStyle?.copyWith(
            color: AppColors.appBarTitle,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.screenWidth * 0.042,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: context.screenHeight * 0.025),

            Text(
              subjectName,
              style: theme.textTheme.headlineLarge,
            ),

            SizedBox(height: context.screenHeight * 0.02),

            Expanded(
              child: SubjectExamsBlocBuilder(subjectName: subjectName, subjectIcon: subjectIcon,),
            ),
          ],
        ),
      ),
    );
  }
}