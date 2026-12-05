import 'package:exam_app_team_1/core/constants/app_colors.dart';
import 'package:exam_app_team_1/core/constants/media_query.dart';
import 'package:exam_app_team_1/features/home/start_exam/widgets/instruction_item.dart';
import 'package:exam_app_team_1/features/home/subject_exams/domain/entities/exam_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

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
  body: SafeArea(
    child: LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth > 600
            ? 600.0
            : constraints.maxWidth;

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
                // Keep your existing Column content here.
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.025),

             
              IconButton(
                onPressed: () => Navigator.pop(context),
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.arrow_back_ios_new,
                  size: width * 0.065,
                  color: AppColors.textPrimary,
                ),
              ),

              SizedBox(height: height * 0.035),

              // Exam title and duration
              Row(
                children: [
                 Image.network(subjectIcon,height: context.screenHeight*0.15,),

                  SizedBox(width: width * 0.025),

                  Expanded(
                    child: Text(
                      subjectName,
                      style: textTheme.headlineLarge?.copyWith(
                        fontSize: width * 0.055,
                      ),
                    ),
                  ),

                  Text(
                    '${exam.duration}' ,
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.primary,
                      fontSize: width * 0.04,
                    ),
                  ),
                ],
              ),

              SizedBox(height: height * 0.018),

              // Exam level and questions
              Row(
                children: [

                  Container(
                    margin: EdgeInsets.symmetric(
                      horizontal: width * 0.025,
                    ),
                    height: height * 0.035,
                    width: 2,
                    color: AppColors.border,
                  ),

                  Text(
                   "${exam.numberOfQuestions}" ,
                    style: textTheme.bodyMedium?.copyWith(
                      fontSize: width * 0.045,
                    ),
                  ),
                ],
              ),

              SizedBox(height: height * 0.025),

              Divider(
                color: AppColors.border,
                thickness: 1,
                height: 1,
              ),

              SizedBox(height: height * 0.04),

              // Instructions title
              Text(
                'Instructions',
                style: textTheme.headlineLarge?.copyWith(
                  fontSize: width * 0.055,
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
                    ),
                  ),
                ),
              ),
            ],
          ),
        )));
        })
      ),
    );
  }
}
