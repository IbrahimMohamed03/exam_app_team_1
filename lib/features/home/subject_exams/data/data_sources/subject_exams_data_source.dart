
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/config/models/exams/responses/exam_response.dart';



abstract interface class SubjectExamsDataSource{
  Future<BaseResponse<ExamResponse>> getExamsBySubject(String subjectId);
}