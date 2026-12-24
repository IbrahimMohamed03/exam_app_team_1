import '../../../../../config/base_response/base_rsponse.dart';
import '../repositories/results_repository.dart';

import 'package:injectable/injectable.dart';

@Injectable()
class ClearLocalResultsUseCase {
  final ResultsRepository _repository;

  ClearLocalResultsUseCase(this._repository);

  Future<BaseResponse<void>> call(String userId) {
    return _repository.clearLocalResults(userId);
  }
}
