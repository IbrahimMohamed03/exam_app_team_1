import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/requests/check_answers_request.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/responses/check_answers_response.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/responses/questions_response.dart';

abstract class QuestionsDataSource {
  Future<BaseResponse<QuestionsResponse>> getExamQuestions(String examId);
  Future<BaseResponse<CheckAnswersResponse>> checkExamAnswers(
      CheckAnswersRequest request);
}
