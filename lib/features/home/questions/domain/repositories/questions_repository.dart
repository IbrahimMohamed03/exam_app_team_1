import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/requests/check_answers_request.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/exam_result_entity.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/question_entity.dart';

abstract interface class QuestionsRepository {
  Future<BaseResponse<List<QuestionEntity>>> getExamQuestions(String examId);
  Future<BaseResponse<ExamResultEntity>> submitExamAnswers(
      CheckAnswersRequest request);
}
