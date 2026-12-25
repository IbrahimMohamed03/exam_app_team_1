import 'package:bloc/bloc.dart';
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/config/base_state/base_state.dart';
import 'package:exam_app_team_1/features/auth/domain/repositories/auth_repository.dart';
import 'package:exam_app_team_1/features/home/Results/domain/entities/answer_option_results_entity.dart';
import 'package:exam_app_team_1/features/home/Results/domain/usecases/get_results_usecase.dart';
import 'package:exam_app_team_1/features/home/Results/presentation/cubit/results_events.dart';
import 'package:exam_app_team_1/features/home/Results/presentation/cubit/results_state.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/exam_result_entity.dart';
import '../../domain/usecases/get_local_results_usecase.dart';

@Injectable()
class ResultsCubit extends Cubit<ResultsState> {
  final GetLocalResultsUseCase _getLocalResultsUseCase;
  final AuthRepository _authRepository;

  ResultsCubit(this._getLocalResultsUseCase, this._authRepository)
    : super(const ResultsState());

  Future<void> onEvent(ResultsEvents event) async {
    switch (event) {
      case LoadResultsEvent():
      case RefreshResultsEvent():
        await _loadResults();
        return;
    }
  }

  Future<void> _loadResults() async {
    emit(state.copyWith(resultsState: const BaseState(isLoading: true)));

    final userId = await _authRepository.getUserId();
    if (userId == null || userId.isEmpty) {
      emit(state.copyWith(resultsState: const BaseState(data: {})));
      return;
    }

    final response = await _getLocalResultsUseCase(userId);

    switch (response) {
      case SuccessBaseResponse<List<ExamResultDetailEntity>>():
        final grouped = _groupAndSortResults(response.data);
        emit(state.copyWith(resultsState: BaseState(data: grouped)));

      case ErrorBaseResponse<List<ExamResultDetailEntity>>():
        emit(
          state.copyWith(resultsState: BaseState(errMsg: response.errorMsg)),
        );
    }
  }

  Map<String, List<ExamResultDetailEntity>> _groupAndSortResults(
    List<ExamResultDetailEntity> results,
  ) {
    final Map<String, List<ExamResultDetailEntity>> grouped = {};

    for (final item in results) {
      final subject = item.subjectName.isNotEmpty ? item.subjectName : 'Other';
      if (!grouped.containsKey(subject)) {
        grouped[subject] = [];
      }
      grouped[subject]!.add(item);
    }

    grouped.forEach((key, list) {
      list.sort((a, b) {
        final dateA =
            DateTime.tryParse(a.date) ?? DateTime.fromMillisecondsSinceEpoch(0);
        final dateB =
            DateTime.tryParse(b.date) ?? DateTime.fromMillisecondsSinceEpoch(0);
        return dateB.compareTo(dateA);
      });
    });

    return grouped;
  }
}
