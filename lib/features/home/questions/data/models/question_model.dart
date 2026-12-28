import 'package:exam_app_team_1/features/home/questions/data/models/answer_model.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/question_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'question_model.g.dart';

@JsonSerializable()
class QuestionModel {
  @JsonKey(name: "_id")
  final String id;
  @JsonKey(name: "question")
  final String question;
  @JsonKey(name: "answers")
  final List<AnswerModel> answers;
  @JsonKey(name: "type")
  final String? type;
  @JsonKey(name: "correct")
  final String? correct;
  @JsonKey(name: "subject")
  final dynamic subject;
  @JsonKey(name: "exam")
  final dynamic exam;

  const QuestionModel({
    required this.id,
    required this.question,
    required this.answers,
    this.type,
    this.correct,
    this.subject,
    this.exam,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$QuestionModelToJson(this);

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
