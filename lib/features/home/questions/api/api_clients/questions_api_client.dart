import 'package:dio/dio.dart';
import 'package:exam_app_team_1/core/constants/app_endpoints.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/requests/check_answers_request.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/responses/check_answers_response.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/responses/questions_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'questions_api_client.g.dart';

@RestApi()
@LazySingleton()
abstract class QuestionsApiClient {
  @factoryMethod
  factory QuestionsApiClient(Dio dio) = _QuestionsApiClient;

  @GET(AppEndpoints.getQuestions)
  Future<QuestionsResponse> getExamQuestions(
    @Query('exam') String examId,
  );

  @POST(AppEndpoints.checkQuestions)
  Future<CheckAnswersResponse> checkExamAnswers(
    @Body() CheckAnswersRequest request,
  );
}
