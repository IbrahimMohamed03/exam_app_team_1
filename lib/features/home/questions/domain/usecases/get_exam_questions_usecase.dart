import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/question_entity.dart';
import 'package:exam_app_team_1/features/home/questions/domain/repositories/questions_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetExamQuestionsUseCase {
  final QuestionsRepository questionsRepository;

  GetExamQuestionsUseCase(this.questionsRepository);

  Future<BaseResponse<List<QuestionEntity>>> call(String examId) async {
    return await questionsRepository.getExamQuestions(examId);
  }
}
