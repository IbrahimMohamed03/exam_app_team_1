import 'package:exam_app_team_1/features/home/questions/domain/entities/answer_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'answer_model.freezed.dart';
part 'answer_model.g.dart';

@Freezed(makeCollectionsUnmodifiable: false)
abstract class AnswerModel with _$AnswerModel {
  const factory AnswerModel({
    @JsonKey(name: "answer") required String answer,
    @JsonKey(name: "key") required String key,
  }) = _AnswerModel;

  factory AnswerModel.fromJson(Map<String, dynamic> json) =>
      _$AnswerModelFromJson(json);
}

extension AnswerModelMapper on AnswerModel {
  AnswerEntity toDomain() {
    return AnswerEntity(
      answer: answer,
      key: key,
    );
  }
}
