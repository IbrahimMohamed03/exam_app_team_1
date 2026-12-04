import 'package:exam_app_team_1/config/base_state/base_state.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/exam_result_entity.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/question_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'exam_state.freezed.dart';

@Freezed(makeCollectionsUnmodifiable: false)
abstract class ExamState with _$ExamState {
  const factory ExamState({
    @Default(BaseState<List<QuestionEntity>>())
    BaseState<List<QuestionEntity>> questionsState,
    @Default(BaseState<ExamResultEntity>())
    BaseState<ExamResultEntity> submitState,
    @Default([]) List<QuestionEntity> questions,
    @Default(0) int currentIndex,
    @Default({}) Map<String, List<String>> selectedAnswers,
    @Default(0) int remainingSeconds,
    @Default(false) bool isTimeOut,
    @Default(false) bool isFinished,
    ExamResultEntity? result,
  }) = _ExamState;
}
