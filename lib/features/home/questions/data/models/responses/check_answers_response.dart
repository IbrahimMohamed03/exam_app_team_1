import 'package:exam_app_team_1/features/home/questions/domain/entities/exam_result_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'check_answers_response.freezed.dart';
part 'check_answers_response.g.dart';

@Freezed(makeCollectionsUnmodifiable: false)
abstract class CheckAnswersResponse with _$CheckAnswersResponse {
  const factory CheckAnswersResponse({
    @JsonKey(name: "message") required String message,
    @JsonKey(name: "correct") required int correct,
    @JsonKey(name: "wrong") required int wrong,
    @JsonKey(name: "total") required int total,
    @JsonKey(name: "score") required num score,
  }) = _CheckAnswersResponse;

  factory CheckAnswersResponse.fromJson(Map<String, dynamic> json) =>
      _$CheckAnswersResponseFromJson(json);
}

extension CheckAnswersResponseMapper on CheckAnswersResponse {
  ExamResultEntity toDomain() {
    return ExamResultEntity(
      correct: correct,
      wrong: wrong,
      total: total,
      score: score,
    );
  }
}
