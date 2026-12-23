import 'package:equatable/equatable.dart';
import 'package:exam_app_team_1/features/home/Results/domain/entities/question_result_entity.dart';

class ExamResultDetailEntity extends Equatable {
  final String id;
  final String examId;
  final String examTitle;
  final String subjectName;
  final String? subjectIcon;
  final int duration;
  final String date;
  final num score;
  final int correctCount;
  final int wrongCount;
  final int totalQuestions;
  final List<QuestionResultDetailEntity> questions;

  @override
  List<Object?> get props => [
    id,
    examId,
    examTitle,
    subjectName,
    subjectIcon,
    duration,
    date,
    score,
    correctCount,
    wrongCount,
    totalQuestions,
    questions,
  ];

  const ExamResultDetailEntity({
    required this.id,
    required this.examId,
    required this.examTitle,
    required this.subjectName,
    this.subjectIcon,
    required this.duration,
    required this.date,
    required this.score,
    required this.correctCount,
    required this.wrongCount,
    required this.totalQuestions,
    required this.questions,
  });
}
