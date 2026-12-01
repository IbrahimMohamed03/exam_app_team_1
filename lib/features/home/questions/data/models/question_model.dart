import 'package:exam_app_team_1/features/home/questions/data/models/answer_model.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/question_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_model.freezed.dart';
part 'question_model.g.dart';

@Freezed(makeCollectionsUnmodifiable: false)
abstract class QuestionModel with _$QuestionModel {
  const factory QuestionModel({
    @JsonKey(name: "_id") required String id,
    @JsonKey(name: "question") required String question,
    @JsonKey(name: "answers") required List<AnswerModel> answers,
    @JsonKey(name: "type") String? type,
    @JsonKey(name: "correct") String? correct,
    @JsonKey(name: "subject") dynamic subject,
    @JsonKey(name: "exam") dynamic exam,
  }) = _QuestionModel;

  factory QuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionModelFromJson(json);
}

extension QuestionModelMapper on QuestionModel {
  QuestionType get derivedQuestionType {
    if (type?.toLowerCase() == 'multiple' ||
        type?.toLowerCase() == 'multiple_choice') {
      return QuestionType.multipleChoice;
    }
    if (type?.toLowerCase() == 'single' ||
        type?.toLowerCase() == 'single_choice') {
      return QuestionType.singleChoice;
    }
    if (correct != null && correct!.contains(',')) {
      return QuestionType.multipleChoice;
    }
    return QuestionType.singleChoice;
  }

  QuestionEntity toDomain() {
    String? parsedSubject;
    if (subject is Map && subject['name'] != null) {
      parsedSubject = subject['name'].toString();
    } else if (subject is String) {
      parsedSubject = subject;
    }

    String? parsedExam;
    if (exam is Map && exam['title'] != null) {
      parsedExam = exam['title'].toString();
    } else if (exam is String) {
      parsedExam = exam;
    }

    return QuestionEntity(
      id: id,
      question: question,
      answers: answers.map((a) => a.toDomain()).toList(),
      questionType: derivedQuestionType,
      correct: correct,
      subject: parsedSubject,
      exam: parsedExam,
    );
  }
}
