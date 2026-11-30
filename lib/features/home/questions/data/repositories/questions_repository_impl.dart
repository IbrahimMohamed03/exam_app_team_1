import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/home/questions/data/datasources/questions_data_source.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/question_model.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/requests/check_answers_request.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/responses/check_answers_response.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/responses/questions_response.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/exam_result_entity.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/question_entity.dart';
import 'package:exam_app_team_1/features/home/questions/domain/repositories/questions_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: QuestionsRepository)
class QuestionsRepositoryImpl implements QuestionsRepository {
  final QuestionsDataSource questionsDataSource;

  QuestionsRepositoryImpl(this.questionsDataSource);

  @override
  Future<BaseResponse<List<QuestionEntity>>> getExamQuestions(
      String examId) async {
    final response = await questionsDataSource.getExamQuestions(examId);

    switch (response) {
      case SuccessBaseResponse<QuestionsResponse>():
        final questions =
            response.data.questions.map((q) => q.toDomain()).toList();
        return SuccessBaseResponse<List<QuestionEntity>>(questions);

      case ErrorBaseResponse<QuestionsResponse>():
        return ErrorBaseResponse<List<QuestionEntity>>(
            errorObj: response.errorObj);
    }
  }

  @override
  Future<BaseResponse<ExamResultEntity>> submitExamAnswers(
      CheckAnswersRequest request) async {
    final response = await questionsDataSource.checkExamAnswers(request);

    switch (response) {
      case SuccessBaseResponse<CheckAnswersResponse>():
        final result = response.data.toDomain();
        return SuccessBaseResponse<ExamResultEntity>(result);

      case ErrorBaseResponse<CheckAnswersResponse>():
        return ErrorBaseResponse<ExamResultEntity>(
            errorObj: response.errorObj);
    }
  }
}
