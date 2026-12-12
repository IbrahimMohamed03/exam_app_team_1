import 'dart:convert';

import 'package:exam_app_team_1/features/home/Results/api/api_clients/results_api_client.dart';
import 'package:exam_app_team_1/features/home/Results/data/datasources/results_data_source.dart';
import 'package:exam_app_team_1/features/home/Results/data/models/local_exam_result_model.dart';
import 'package:exam_app_team_1/features/home/Results/data/models/responese/results_response.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  final SharedPreferences _prefs;

  ResultsLocalDataSourceImpl(this._prefs);

  String _getKey(String userId) => 'exam_results_$userId';

  @override
  Future<List<LocalExamResultModel>> getLocalResults(String userId) async {
    final key = _getKey(userId);
    final rawJson = _prefs.getString(key);
    if (rawJson == null || rawJson.isEmpty) {
      return [];
    }
    try {
      final List<dynamic> jsonList = jsonDecode(rawJson);
      return jsonList
          .map((item) => LocalExamResultModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<void> saveLocalResult(String userId, LocalExamResultModel result) async {
    final currentResults = await getLocalResults(userId);
    // Add new result at the beginning of history
    currentResults.insert(0, result);
    final encoded = jsonEncode(currentResults.map((r) => r.toJson()).toList());
    await _prefs.setString(_getKey(userId), encoded);
  }

  @override
  Future<void> clearLocalResults(String userId) async {
    await _prefs.remove(_getKey(userId));
  }
}
