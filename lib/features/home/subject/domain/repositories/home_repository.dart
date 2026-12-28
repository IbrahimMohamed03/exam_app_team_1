
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/home/subject/data/models/paginated_subjects.dart';

abstract interface class HomeRepository{

  Future<BaseResponse<PaginatedSubjects>> getAllSubjects({required int page,required int limit});

}