import 'package:exam_app_team_1/features/home/questions/domain/entities/exam_result_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'check_answers_response.g.dart';

@JsonSerializable()
class CheckAnswersResponse {
  @JsonKey(name: "message")
  final String message;
  @JsonKey(name: "correct")
  final int correct;
  @JsonKey(name: "wrong")
  final int wrong;
  @JsonKey(name: "total")
  final int total;
  @JsonKey(name: "score")
  final num score;

  const CheckAnswersResponse({
    required this.message,
    required this.correct,
    required this.wrong,
    required this.total,
    required this.score,
  });

  factory CheckAnswersResponse.fromJson(Map<String, dynamic> json) =>
      _$CheckAnswersResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CheckAnswersResponseToJson(this);

  ExamResultEntity toDomain() {
    return ExamResultEntity(
      correct: correct,
      wrong: wrong,
      total: total,
      score: score,
    );
  }
}
