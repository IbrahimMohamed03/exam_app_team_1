import 'answer_entity.dart';

enum QuestionType { singleChoice, multipleChoice }

class QuestionEntity {
  final String id;
  final String question;
  final List<AnswerEntity> answers;
  final QuestionType questionType;
  final String? correct;
  final String? subject;
  final String? exam;

  const QuestionEntity({
    required this.id,
    required this.question,
    required this.answers,
    required this.questionType,
    this.correct,
    this.subject,
    this.exam,
  });
}
