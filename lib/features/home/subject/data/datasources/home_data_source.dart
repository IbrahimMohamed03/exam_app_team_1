import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/home/subject/data/models/responses/subject_response.dart';

abstract interface class HomeDataSource{

  Future<BaseResponse<SubjectResponse>> getAllSubjects({ 
    required int page,
    required int limit,});
  }