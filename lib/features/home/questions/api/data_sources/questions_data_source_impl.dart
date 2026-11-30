import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/core/utils/safe_call.dart';
import 'package:exam_app_team_1/features/home/questions/api/api_clients/questions_api_client.dart';
import 'package:exam_app_team_1/features/home/questions/data/datasources/questions_data_source.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/requests/check_answers_request.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/responses/check_answers_response.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/responses/questions_response.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: QuestionsDataSource)
class QuestionsDataSourceImpl implements QuestionsDataSource {
  final QuestionsApiClient questionsApiClient;

  QuestionsDataSourceImpl(this.questionsApiClient);

  @override
  Future<BaseResponse<QuestionsResponse>> getExamQuestions(String examId) {
    return safeCall(() => questionsApiClient.getExamQuestions(examId));
  }

  @override
  Future<BaseResponse<CheckAnswersResponse>> checkExamAnswers(
      CheckAnswersRequest request) {
    return safeCall(() => questionsApiClient.checkExamAnswers(request));
  }
}
