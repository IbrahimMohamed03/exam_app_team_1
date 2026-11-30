import 'package:freezed_annotation/freezed_annotation.dart';

part 'check_answers_request.freezed.dart';
part 'check_answers_request.g.dart';

@Freezed(makeCollectionsUnmodifiable: false)
abstract class QuestionAnswerInput with _$QuestionAnswerInput {
  const factory QuestionAnswerInput({
    @JsonKey(name: "questionId") required String questionId,
    @JsonKey(name: "correct") required String correctKey,
  }) = _QuestionAnswerInput;

  factory QuestionAnswerInput.fromJson(Map<String, dynamic> json) =>
      _$QuestionAnswerInputFromJson(json);
}

@Freezed(makeCollectionsUnmodifiable: false)
abstract class CheckAnswersRequest with _$CheckAnswersRequest {
  const factory CheckAnswersRequest({
    @JsonKey(name: "answers") required List<QuestionAnswerInput> answers,
  }) = _CheckAnswersRequest;

  factory CheckAnswersRequest.fromJson(Map<String, dynamic> json) =>
      _$CheckAnswersRequestFromJson(json);
}
