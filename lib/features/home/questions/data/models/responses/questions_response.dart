import 'package:exam_app_team_1/features/home/questions/data/models/question_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'questions_response.freezed.dart';
part 'questions_response.g.dart';

@Freezed(makeCollectionsUnmodifiable: false)
abstract class QuestionsResponse with _$QuestionsResponse {
  const factory QuestionsResponse({
    @JsonKey(name: "message") required String message,
    @JsonKey(name: "questions") required List<QuestionModel> questions,
  }) = _QuestionsResponse;

  factory QuestionsResponse.fromJson(Map<String, dynamic> json) =>
      _$QuestionsResponseFromJson(json);
}
