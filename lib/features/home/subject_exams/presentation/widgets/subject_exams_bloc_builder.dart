import 'package:exam_app_team_1/config/routing/args/start_exam_arguments.dart';
import 'package:exam_app_team_1/config/routing/routes.dart';
import 'package:exam_app_team_1/features/home/subject_exams/presentation/cubit/subject_exams_state.dart';
import 'package:exam_app_team_1/features/home/subject_exams/presentation/cubit/subject_exams_view_model.dart';
import 'package:exam_app_team_1/features/home/subject_exams/presentation/widgets/exam_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SubjectExamsBlocBuilder extends StatelessWidget {
  final String subjectName;
  final String subjectIcon;
  const SubjectExamsBlocBuilder({super.key,required this.subjectName,required this.subjectIcon});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SubjectExamsCubit, SubjectExamsState>(
      builder: (context, state) {
        if (state.examState?.isLoading == true) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (state.examState?.errMsg != null) {
          return Center(
            child: Text(state.examState!.errMsg!),
          );
        }

        final exams = state.examState?.data ?? [];

        if (exams.isEmpty) {
          return const Center(
            child: Text('No exams available'),
          );
        }

        return ListView.separated(
          itemCount: exams.length,
          padding: const EdgeInsets.all(16),
          separatorBuilder: (context, index) =>
              const SizedBox(height: 16),
          itemBuilder: (context, index) {
            return InkWell(
              onTap: (){
              context.push(
                Routes.startExam,
                extra: StartExamArguments(exam: exams[index], subjectName: subjectName, subjectIcon: subjectIcon));
              },
              child: ExamCard(
                subjectIcon: subjectIcon,
              exam: exams[index],
            ),);
          },
        );
      },
    );
  }
}