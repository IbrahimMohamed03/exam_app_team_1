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
  Future<QuestionsResponse> getExamQuestions(String examId) {
    return questionsApiClient.getExamQuestions(examId);
  }

  @override
  Future<CheckAnswersResponse> checkExamAnswers(CheckAnswersRequest request) {
    return questionsApiClient.checkExamAnswers(request);
  }
}
