import 'package:exam_app_team_1/features/home/Results/domain/entities/results_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'local_exam_result_model.g.dart';

@JsonSerializable()
class LocalAnswerOptionModel {
  final String key;
  final String text;

  const LocalAnswerOptionModel({
    required this.key,
    required this.text,
  });

  factory LocalAnswerOptionModel.fromJson(Map<String, dynamic> json) =>
      _$LocalAnswerOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$LocalAnswerOptionModelToJson(this);

  AnswerOptionDetailEntity toDomain() =>
      AnswerOptionDetailEntity(key: key, text: text);

  factory LocalAnswerOptionModel.fromDomain(AnswerOptionDetailEntity entity) {
    return LocalAnswerOptionModel(key: entity.key, text: entity.text);
  }
}

@JsonSerializable(explicitToJson: true)
class LocalQuestionDetailModel {
  final String id;
  final String text;
  final List<LocalAnswerOptionModel> answers;
  final List<String> selectedAnswers;
  final String? correctAnswer;

  const LocalQuestionDetailModel({
    required this.id,
    required this.text,
    required this.answers,
    required this.selectedAnswers,
    this.correctAnswer,
  });

  factory LocalQuestionDetailModel.fromJson(Map<String, dynamic> json) =>
      _$LocalQuestionDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$LocalQuestionDetailModelToJson(this);

  QuestionResultDetailEntity toDomain() {
    return QuestionResultDetailEntity(
      id: id,
      text: text,
      answers: answers.map((a) => a.toDomain()).toList(),
      selectedAnswers: selectedAnswers,
      correctAnswer: correctAnswer,
    );
  }

  factory LocalQuestionDetailModel.fromDomain(
      QuestionResultDetailEntity entity) {
    return LocalQuestionDetailModel(
      id: entity.id,
      text: entity.text,
      answers:
          entity.answers.map((a) => LocalAnswerOptionModel.fromDomain(a)).toList(),
      selectedAnswers: entity.selectedAnswers,
      correctAnswer: entity.correctAnswer,
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LocalExamResultModel {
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
  final List<LocalQuestionDetailModel> questions;

  const LocalExamResultModel({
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

  factory LocalExamResultModel.fromJson(Map<String, dynamic> json) =>
      _$LocalExamResultModelFromJson(json);

  Map<String, dynamic> toJson() => _$LocalExamResultModelToJson(this);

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
