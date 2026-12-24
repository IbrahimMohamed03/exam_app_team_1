import 'package:equatable/equatable.dart';

import 'answer_option_results_entity.dart';

class QuestionResultDetailEntity extends Equatable {
  final String id;
  final String text;
  final List<AnswerOptionDetailEntity> answers;
  final List<String> selectedAnswers;
  final String? correctAnswer;

  @override
  List<Object?> get props => [
    id,
    text,
    answers,
    selectedAnswers,
    correctAnswer,
  ];

  const QuestionResultDetailEntity({
    required this.id,
    required this.text,
    required this.answers,
    required this.selectedAnswers,
    this.correctAnswer,
  });
}
