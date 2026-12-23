import 'package:exam_app_team_1/features/home/Results/api/api_clients/results_api_client.dart';
import 'package:exam_app_team_1/features/home/Results/data/datasources/results_data_source.dart';
import 'package:exam_app_team_1/features/home/Results/data/models/local/local_exam_result_model.dart';
import 'package:exam_app_team_1/features/home/Results/data/models/responese/results_response.dart';
import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ResultsRemoteDataSource)
class ResultsRemoteDataSourceImpl implements ResultsRemoteDataSource {
  final ResultsApiClient _apiClient;

  ResultsRemoteDataSourceImpl(this._apiClient);

  @override
  Future<ResultsResponse> getQuestionsHistory() {
    return _apiClient.getQuestionsHistory();
  }
}

@LazySingleton(as: ResultsLocalDataSource)
class ResultsLocalDataSourceImpl implements ResultsLocalDataSource {
  ResultsLocalDataSourceImpl();

  String _getBoxName(String userId) => 'exam_results_$userId';

  Future<Box<LocalExamResultModel>> _openBox(String userId) async {
    final boxName = _getBoxName(userId);
    if (Hive.isBoxOpen(boxName)) {
      return Hive.box<LocalExamResultModel>(boxName);
    } else {
      return await Hive.openBox<LocalExamResultModel>(boxName);
    }
  }

  @override
  Future<List<LocalExamResultModel>> getLocalResults(String userId) async {
    final box = await _openBox(userId);
    return box.values.toList().reversed.toList();
  }

  @override
  Future<void> saveLocalResult(
    String userId,
    LocalExamResultModel result,
  ) async {
    final box = await _openBox(userId);
    await box.add(result);
  }

  @override
  Future<void> clearLocalResults(String userId) async {
    final box = await _openBox(userId);
    await box.clear();
  }
}
