import 'package:exam_app_team_1/features/home/Results/domain/entities/answer_option_results_entity.dart';
import 'package:hive_ce/hive.dart';

part 'local_answer_option_model.g.dart';

@HiveType(typeId: 0)
class LocalAnswerOptionModel {
  @HiveField(0)
  final String key;
  @HiveField(1)
  final String text;

  LocalAnswerOptionModel({required this.key, required this.text});

  AnswerOptionDetailEntity toDomain() =>
      AnswerOptionDetailEntity(key: key, text: text);

  factory LocalAnswerOptionModel.fromDomain(AnswerOptionDetailEntity entity) {
    return LocalAnswerOptionModel(key: entity.key, text: entity.text);
  }
}
