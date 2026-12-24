import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/home/Results/domain/entities/answer_option_results_entity.dart';

import '../entities/exam_result_entity.dart';

abstract interface class ResultsRepository {
  Future<BaseResponse<List<ExamResultDetailEntity>>> getRemoteHistory();
  Future<BaseResponse<List<ExamResultDetailEntity>>> getLocalResults(
    String userId,
  );
  Future<BaseResponse<void>> saveLocalResult(
    String userId,
    ExamResultDetailEntity result,
  );
  Future<BaseResponse<void>> clearLocalResults(String userId);
}
