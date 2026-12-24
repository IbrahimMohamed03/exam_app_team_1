import 'package:exam_app_team_1/features/home/Results/data/models/responese/history_exam_model.dart';
import 'package:exam_app_team_1/features/home/Results/domain/entities/answer_option_results_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/exam_result_entity.dart';

part 'history_item_model.g.dart';

@JsonSerializable(explicitToJson: true)
class HistoryItemModel {
  @JsonKey(name: "_id")
  final String? id;
  @JsonKey(name: "exam")
  final HistoryExamModel? exam;
  @JsonKey(name: "score")
  final num? score;
  @JsonKey(name: "correct")
  final int? correct;
  @JsonKey(name: "wrong")
  final int? wrong;
  @JsonKey(name: "total")
  final int? total;
  @JsonKey(name: "createdAt")
  final String? createdAt;

  const HistoryItemModel({
    this.id,
    this.exam,
    this.score,
    this.correct,
    this.wrong,
    this.total,
    this.createdAt,
  });

  factory HistoryItemModel.fromJson(Map<String, dynamic> json) =>
      _$HistoryItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$HistoryItemModelToJson(this);

  ExamResultDetailEntity toDomain() {
    return ExamResultDetailEntity(
      id: id ?? '',
      examId: exam?.id ?? '',
      examTitle: exam?.title ?? 'Exam',
      subjectName: exam?.subject?.name ?? 'Subject',
      subjectIcon: exam?.subject?.icon,
      duration: exam?.duration ?? 0,
      date: createdAt ?? DateTime.now().toIso8601String(),
      score: score ?? 0,
      correctCount: correct ?? 0,
      wrongCount: wrong ?? 0,
      totalQuestions: total ?? (exam?.numberOfQuestions ?? 0),
      questions: const [],
    );
  }
}
