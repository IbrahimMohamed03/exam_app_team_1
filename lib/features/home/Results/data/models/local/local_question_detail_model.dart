import 'package:exam_app_team_1/features/home/Results/data/models/local/local_answer_option_model.dart';
import 'package:exam_app_team_1/features/home/Results/domain/entities/answer_option_results_entity.dart';
import 'package:hive_ce/hive.dart';

import '../../../domain/entities/question_result_entity.dart';

part 'local_question_detail_model.g.dart';

@HiveType(typeId: 1)
class LocalQuestionDetailModel {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String text;
  @HiveField(2)
  final List<LocalAnswerOptionModel> answers;
  @HiveField(3)
  final List<String> selectedAnswers;
  @HiveField(4)
  final String? correctAnswer;

  LocalQuestionDetailModel({
    required this.id,
    required this.text,
    required this.answers,
    required this.selectedAnswers,
    this.correctAnswer,
  });

  QuestionResultDetailEntity toDomain() {
    return QuestionResultDetailEntity(
      id: id,
      text: text,
      answers: answers.map((a) => a.toDomain()).toList(),
      selectedAnswers: selectedAnswers,
      correctAnswer: correctAnswer,
    );
  }

  factory LocalQuestionDetailModel.fromDomain(
    QuestionResultDetailEntity entity,
  ) {
    return LocalQuestionDetailModel(
      id: entity.id,
      text: entity.text,
      answers: entity.answers
          .map((a) => LocalAnswerOptionModel.fromDomain(a))
          .toList(),
      selectedAnswers: entity.selectedAnswers,
      correctAnswer: entity.correctAnswer,
    );
  }
}
