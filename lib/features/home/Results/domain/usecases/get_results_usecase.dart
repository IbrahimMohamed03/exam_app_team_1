import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/home/Results/domain/repositories/results_repository.dart';
import 'package:injectable/injectable.dart';

import '../entities/exam_result_entity.dart';

@Injectable()
class GetResultsUseCase {
  final ResultsRepository _repository;

  GetResultsUseCase(this._repository);

  Future<BaseResponse<List<ExamResultDetailEntity>>> call() {
    return _repository.getRemoteHistory();
  }
}
