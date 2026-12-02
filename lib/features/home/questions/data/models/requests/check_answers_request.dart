import 'package:json_annotation/json_annotation.dart';

part 'check_answers_request.g.dart';

@JsonSerializable()
class QuestionAnswerInput {
  @JsonKey(name: "questionId")
  final String questionId;
  @JsonKey(name: "correct")
  final String correctKey;

  const QuestionAnswerInput({
    required this.questionId,
    required this.correctKey,
  });

  factory QuestionAnswerInput.fromJson(Map<String, dynamic> json) =>
      _$QuestionAnswerInputFromJson(json);

  Map<String, dynamic> toJson() => _$QuestionAnswerInputToJson(this);
}

@JsonSerializable()
class CheckAnswersRequest {
  @JsonKey(name: "answers")
  final List<QuestionAnswerInput> answers;

  const CheckAnswersRequest({
    required this.answers,
  });

  factory CheckAnswersRequest.fromJson(Map<String, dynamic> json) =>
      _$CheckAnswersRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CheckAnswersRequestToJson(this);
}
