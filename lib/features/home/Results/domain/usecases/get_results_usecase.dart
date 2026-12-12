import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/features/home/Results/domain/entities/results_entity.dart';
import 'package:exam_app_team_1/features/home/Results/domain/repositories/results_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class GetResultsUseCase {
  final ResultsRepository _repository;

  GetResultsUseCase(this._repository);

  Future<BaseResponse<List<ExamResultDetailEntity>>> call() {
    return _repository.getRemoteHistory();
  }
}

@Injectable()
class GetLocalResultsUseCase {
  final ResultsRepository _repository;

  GetLocalResultsUseCase(this._repository);

  Future<BaseResponse<List<ExamResultDetailEntity>>> call(String userId) {
    return _repository.getLocalResults(userId);
  }
}

@Injectable()
class SaveLocalResultUseCase {
  final ResultsRepository _repository;

  SaveLocalResultUseCase(this._repository);

  Future<BaseResponse<void>> call(String userId, ExamResultDetailEntity result) {
    return _repository.saveLocalResult(userId, result);
  }
}

@Injectable()
class ClearLocalResultsUseCase {
  final ResultsRepository _repository;

  ClearLocalResultsUseCase(this._repository);

  Future<BaseResponse<void>> call(String userId) {
    return _repository.clearLocalResults(userId);
  }
}
