
import 'package:exam_app_team_1/features/home/subject_exams/domain/entities/exam_entity.dart';

class StartExamArguments {
  final ExamEntity exam;
  final String subjectName;
  final String subjectIcon;
  

   StartExamArguments({
    required this.exam,
    required this.subjectName, required this.subjectIcon,
  });
}