import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/requests/check_answers_request.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/exam_result_entity.dart';
import 'package:exam_app_team_1/features/home/questions/domain/repositories/questions_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SubmitExamAnswersUseCase {
  final QuestionsRepository questionsRepository;

  SubmitExamAnswersUseCase(this.questionsRepository);

  Future<BaseResponse<ExamResultEntity>> call(
      CheckAnswersRequest request) async {
    return await questionsRepository.submitExamAnswers(request);
  }
}
