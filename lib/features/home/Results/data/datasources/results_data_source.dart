import 'package:exam_app_team_1/features/home/Results/data/models/local/local_exam_result_model.dart';
import 'package:exam_app_team_1/features/home/Results/data/models/responese/results_response.dart';

abstract interface class ResultsRemoteDataSource {
  Future<ResultsResponse> getQuestionsHistory();
}

abstract interface class ResultsLocalDataSource {
  Future<List<LocalExamResultModel>> getLocalResults(String userId);
  Future<void> saveLocalResult(String userId, LocalExamResultModel result);
  Future<void> clearLocalResults(String userId);
}
