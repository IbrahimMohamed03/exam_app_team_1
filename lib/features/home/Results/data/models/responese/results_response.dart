import 'package:exam_app_team_1/features/home/Results/domain/entities/results_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'results_response.g.dart';

@JsonSerializable(explicitToJson: true)
class HistorySubjectModel {
  @JsonKey(name: "_id")
  final String? id;
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "icon")
  final String? icon;

  const HistorySubjectModel({
    this.id,
    this.name,
    this.icon,
  });

  factory HistorySubjectModel.fromJson(Map<String, dynamic> json) =>
      _$HistorySubjectModelFromJson(json);

  Map<String, dynamic> toJson() => _$HistorySubjectModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class HistoryExamModel {
  @JsonKey(name: "_id")
  final String? id;
  @JsonKey(name: "title")
  final String? title;
  @JsonKey(name: "duration")
  final int? duration;
  @JsonKey(name: "numberOfQuestions")
  final int? numberOfQuestions;
  @JsonKey(name: "subject")
  final HistorySubjectModel? subject;

  const HistoryExamModel({
    this.id,
    this.title,
    this.duration,
    this.numberOfQuestions,
    this.subject,
  });

  factory HistoryExamModel.fromJson(Map<String, dynamic> json) =>
      _$HistoryExamModelFromJson(json);

  Map<String, dynamic> toJson() => _$HistoryExamModelToJson(this);
}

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

@JsonSerializable(explicitToJson: true)
class ResultsResponse {
  @JsonKey(name: "message")
  final String? message;
  @JsonKey(name: "history")
  final List<HistoryItemModel>? history;

  const ResultsResponse({
    this.message,
    this.history,
  });

  factory ResultsResponse.fromJson(Map<String, dynamic> json) =>
      _$ResultsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ResultsResponseToJson(this);

  List<ExamResultDetailEntity> toDomain() {
    return history?.map((item) => item.toDomain()).toList() ?? [];
  }
}
