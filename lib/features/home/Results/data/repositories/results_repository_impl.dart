import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/core/utils/safe_call.dart';
import 'package:exam_app_team_1/features/home/Results/data/datasources/results_data_source.dart';
import 'package:exam_app_team_1/features/home/Results/data/models/local/local_exam_result_model.dart';
import 'package:exam_app_team_1/features/home/Results/domain/entities/answer_option_results_entity.dart';
import 'package:exam_app_team_1/features/home/Results/domain/repositories/results_repository.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/exam_result_entity.dart';

@LazySingleton(as: ResultsRepository)
class ResultsRepositoryImpl implements ResultsRepository {
  final ResultsRemoteDataSource _remoteDataSource;
  final ResultsLocalDataSource _localDataSource;

  ResultsRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<BaseResponse<List<ExamResultDetailEntity>>> getRemoteHistory() {
    return safeCall(() async {
      final response = await _remoteDataSource.getQuestionsHistory();
      return response.toDomain();
    });
  }

  @override
  Future<BaseResponse<List<ExamResultDetailEntity>>> getLocalResults(
    String userId,
  ) {
    return safeCall(() async {
      final localModels = await _localDataSource.getLocalResults(userId);
      return localModels.map((m) => m.toDomain()).toList();
    });
  }

  @override
  Future<BaseResponse<void>> saveLocalResult(
    String userId,
    ExamResultDetailEntity result,
  ) {
    return safeCall(() async {
      final model = LocalExamResultModel.fromDomain(result);
      await _localDataSource.saveLocalResult(userId, model);
    });
  }

  @override
  Future<BaseResponse<void>> clearLocalResults(String userId) {
    return safeCall(() async {
      await _localDataSource.clearLocalResults(userId);
    });
  }
}
