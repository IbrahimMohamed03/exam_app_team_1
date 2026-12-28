import '../../../../../config/base_response/base_rsponse.dart';
import '../entities/exam_result_entity.dart';
import '../repositories/results_repository.dart';

import 'package:injectable/injectable.dart';

@Injectable()
class GetLocalResultsUseCase {
  final ResultsRepository _repository;

  GetLocalResultsUseCase(this._repository);

  Future<BaseResponse<List<ExamResultDetailEntity>>> call(String userId) {
    return _repository.getLocalResults(userId);
  }
}
