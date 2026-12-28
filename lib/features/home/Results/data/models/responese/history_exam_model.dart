import 'package:exam_app_team_1/features/home/Results/data/models/responese/history_subject_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'history_exam_model.g.dart';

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
