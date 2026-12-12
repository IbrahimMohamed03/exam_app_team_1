  import 'package:dio/dio.dart';
import 'package:exam_app_team_1/core/constants/app_endpoints.dart';
import 'package:exam_app_team_1/features/home/Results/data/models/responese/results_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'results_api_client.g.dart';

@RestApi()
@LazySingleton()
abstract class ResultsApiClient {
  @factoryMethod
  factory ResultsApiClient(Dio dio) = _ResultsApiClient;

  @GET(AppEndpoints.getQuestionsHistory)
  Future<ResultsResponse> getQuestionsHistory();
}
