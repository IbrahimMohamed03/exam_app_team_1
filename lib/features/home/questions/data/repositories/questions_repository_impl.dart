import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/core/utils/safe_call.dart';
import 'package:exam_app_team_1/features/home/questions/data/datasources/questions_data_source.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/question_model.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/requests/check_answers_request.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/responses/check_answers_response.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/exam_result_entity.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/question_entity.dart';
import 'package:exam_app_team_1/features/home/questions/domain/repositories/questions_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: QuestionsRepository)
class QuestionsRepositoryImpl implements QuestionsRepository {
  final QuestionsDataSource questionsDataSource;

  QuestionsRepositoryImpl(this.questionsDataSource);

  @override
  Future<BaseResponse<List<QuestionEntity>>> getExamQuestions(String examId) {
    return safeCall(() async {
      final response = await questionsDataSource.getExamQuestions(examId);
      return response.questions.map((q) => q.toDomain()).toList();
    });
  }

  @override
  Future<BaseResponse<ExamResultEntity>> submitExamAnswers(
      CheckAnswersRequest request) {
    return safeCall(() async {
      final response = await questionsDataSource.checkExamAnswers(request);
      return response.toDomain();
    });
  }
}
