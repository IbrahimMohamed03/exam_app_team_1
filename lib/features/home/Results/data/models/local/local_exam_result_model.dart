import 'package:exam_app_team_1/features/home/Results/data/models/local/local_question_detail_model.dart';
import 'package:exam_app_team_1/features/home/Results/domain/entities/answer_option_results_entity.dart';
import 'package:hive_ce/hive.dart';

import '../../../domain/entities/exam_result_entity.dart';

part 'local_exam_result_model.g.dart';

@HiveType(typeId: 2)
class LocalExamResultModel {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String examId;
  @HiveField(2)
  final String examTitle;
  @HiveField(3)
  final String subjectName;
  @HiveField(4)
  final String? subjectIcon;
  @HiveField(5)
  final int duration;
  @HiveField(6)
  final String date;
  @HiveField(7)
  final num score;
  @HiveField(8)
  final int correctCount;
  @HiveField(9)
  final int wrongCount;
  @HiveField(10)
  final int totalQuestions;
  @HiveField(11)
  final List<LocalQuestionDetailModel> questions;

  LocalExamResultModel({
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

  ExamResultDetailEntity toDomain() {
    return ExamResultDetailEntity(
      id: id,
      examId: examId,
      examTitle: examTitle,
      subjectName: subjectName,
      subjectIcon: subjectIcon,
      duration: duration,
      date: date,
      score: score,
      correctCount: correctCount,
      wrongCount: wrongCount,
      totalQuestions: totalQuestions,
      questions: questions.map((q) => q.toDomain()).toList(),
    );
  }

  factory LocalExamResultModel.fromDomain(ExamResultDetailEntity entity) {
    return LocalExamResultModel(
      id: entity.id,
      examId: entity.examId,
      examTitle: entity.examTitle,
      subjectName: entity.subjectName,
      subjectIcon: entity.subjectIcon,
      duration: entity.duration,
      date: entity.date,
      score: entity.score,
      correctCount: entity.correctCount,
      wrongCount: entity.wrongCount,
      totalQuestions: entity.totalQuestions,
      questions: entity.questions
          .map((q) => LocalQuestionDetailModel.fromDomain(q))
          .toList(),
    );
  }
}
