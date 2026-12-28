import 'package:exam_app_team_1/features/home/Results/data/models/responese/history_item_model.dart';
import 'package:exam_app_team_1/features/home/Results/domain/entities/answer_option_results_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/exam_result_entity.dart';

part 'results_response.g.dart';

@JsonSerializable(explicitToJson: true)
class ResultsResponse {
  @JsonKey(name: "message")
  final String? message;
  @JsonKey(name: "history")
  final List<HistoryItemModel>? history;

  const ResultsResponse({this.message, this.history});

  factory ResultsResponse.fromJson(Map<String, dynamic> json) =>
      _$ResultsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ResultsResponseToJson(this);

  List<ExamResultDetailEntity> toDomain() {
    return history?.map((item) => item.toDomain()).toList() ?? [];
  }
}
