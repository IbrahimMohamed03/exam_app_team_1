import 'package:exam_app_team_1/config/base_state/base_state.dart';
import 'package:exam_app_team_1/features/home/Results/domain/entities/answer_option_results_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/exam_result_entity.dart';

part 'results_state.freezed.dart';

@Freezed(makeCollectionsUnmodifiable: false)
abstract class ResultsState with _$ResultsState {
  const factory ResultsState({
    @Default(BaseState<Map<String, List<ExamResultDetailEntity>>>())
    BaseState<Map<String, List<ExamResultDetailEntity>>> resultsState,
  }) = _ResultsState;
}
