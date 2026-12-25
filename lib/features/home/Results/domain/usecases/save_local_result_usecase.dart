import '../../../../../config/base_response/base_rsponse.dart';
import '../entities/exam_result_entity.dart';
import '../repositories/results_repository.dart';

import 'package:injectable/injectable.dart';

@Injectable()
class SaveLocalResultUseCase {
  final ResultsRepository _repository;

  SaveLocalResultUseCase(this._repository);

  Future<BaseResponse<void>> call(
    String userId,
    ExamResultDetailEntity result,
  ) {
    return _repository.saveLocalResult(userId, result);
  }
}
