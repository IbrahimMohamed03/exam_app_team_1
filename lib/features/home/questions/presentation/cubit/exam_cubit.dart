import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:exam_app_team_1/config/base_response/base_rsponse.dart';
import 'package:exam_app_team_1/config/base_state/base_state.dart';
import 'package:exam_app_team_1/features/auth/domain/repositories/auth_repository.dart';
import 'package:exam_app_team_1/features/home/Results/domain/entities/answer_option_results_entity.dart';
import 'package:exam_app_team_1/features/home/questions/data/models/requests/check_answers_request.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/exam_result_entity.dart';
import 'package:exam_app_team_1/features/home/questions/domain/entities/question_entity.dart';
import 'package:exam_app_team_1/features/home/questions/domain/usecases/get_exam_questions_usecase.dart';
import 'package:exam_app_team_1/features/home/questions/domain/usecases/submit_exam_answers_usecase.dart';
import 'package:exam_app_team_1/features/home/questions/presentation/cubit/exam_events.dart';
import 'package:exam_app_team_1/features/home/questions/presentation/cubit/exam_state.dart';
import 'package:injectable/injectable.dart';

import '../../../Results/domain/entities/exam_result_entity.dart';
import '../../../Results/domain/entities/question_result_entity.dart';
import '../../../Results/domain/usecases/save_local_result_usecase.dart';

@Injectable()
class ExamCubit extends Cubit<ExamState> {
  final GetExamQuestionsUseCase _getExamQuestionsUseCase;
  final SubmitExamAnswersUseCase _submitExamAnswersUseCase;
  final SaveLocalResultUseCase _saveLocalResultUseCase;
  final AuthRepository _authRepository;

  Timer? _timer;
  int _initialDurationMinutes = 0;
  String examId = '';
  String examTitle = '';
  String subjectName = '';
  String subjectIcon = '';
  ExamResultDetailEntity? lastResultDetail;

  int get durationMinutes => _initialDurationMinutes;

  ExamCubit(
    this._getExamQuestionsUseCase,
    this._submitExamAnswersUseCase,
    this._saveLocalResultUseCase,
    this._authRepository,
  ) : super(const ExamState());

  Future<void> onEvent(ExamEvents event) async {
    switch (event) {
      case LoadQuestionsEvent():
        await _loadQuestions(
          event.examId,
          event.durationMinutes,
          event.examTitle,
          subjectName: event.subjectName,
          subjectIcon: event.subjectIcon,
        );
        return;

      case SelectAnswerEvent():
        _selectAnswer(event.questionId, event.answerKey, event.questionType);
        return;

      case NextQuestionEvent():
        await _nextQuestion();
        return;

      case BackQuestionEvent():
        _backQuestion();
        return;

      case TimerTickEvent():
        _onTimerTick(event.remainingSeconds);
        return;

      case FinishExamEvent():
        await _finishExam();
        return;

      case RestartExamEvent():
        _restartExam();
        return;
    }
  }

  Future<void> _loadQuestions(
    String examId,
    int durationMinutes,
    String examTitle, {
    String subjectName = '',
    String subjectIcon = '',
  }) async {
    this.examId = examId;
    this.examTitle = examTitle;
    this.subjectName = subjectName;
    this.subjectIcon = subjectIcon;
    _initialDurationMinutes = durationMinutes;
    lastResultDetail = null;
    _timer?.cancel();

    emit(state.copyWith(
      questionsState: const BaseState(isLoading: true),
      questions: [],
      currentIndex: 0,
      selectedAnswers: {},
      isTimeOut: false,
      isFinished: false,
      result: null,
      submitState: const BaseState(),
    ));

    final response = await _getExamQuestionsUseCase(examId);

    switch (response) {
      case SuccessBaseResponse<List<QuestionEntity>>():
        final questions = response.data;
        final totalSeconds = durationMinutes * 60;

        emit(state.copyWith(
          questionsState: BaseState(data: questions),
          questions: questions,
          remainingSeconds: totalSeconds,
          currentIndex: 0,
        ));

        _startTimer();

      case ErrorBaseResponse<List<QuestionEntity>>():
        emit(state.copyWith(
          questionsState: BaseState(errMsg: response.errorMsg),
        ));
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (isClosed) {
        timer.cancel();
        return;
      }
      final currentRemaining = state.remainingSeconds - 1;
      onEvent(TimerTickEvent(remainingSeconds: currentRemaining));
    });
  }

  void _onTimerTick(int remainingSeconds) {
    if (state.isFinished || state.isTimeOut) return;

    if (remainingSeconds <= 0) {
      _timer?.cancel();
      emit(state.copyWith(
        remainingSeconds: 0,
        isTimeOut: true,
      ));
      _finishExam();
    } else {
      emit(state.copyWith(remainingSeconds: remainingSeconds));
    }
  }

  void _selectAnswer(
      String questionId, String answerKey, QuestionType questionType) {
    if (state.isFinished || state.isTimeOut || state.submitState.isLoading) {
      return;
    }

    final currentSelected =
        List<String>.from(state.selectedAnswers[questionId] ?? []);

    if (questionType == QuestionType.singleChoice) {
      currentSelected.clear();
      currentSelected.add(answerKey);
    } else {
      if (currentSelected.contains(answerKey)) {
        currentSelected.remove(answerKey);
      } else {
        currentSelected.add(answerKey);
      }
    }

    final updatedMap = Map<String, List<String>>.from(state.selectedAnswers);
    if (currentSelected.isEmpty) {
      updatedMap.remove(questionId);
    } else {
      updatedMap[questionId] = currentSelected;
    }

    emit(state.copyWith(selectedAnswers: updatedMap));
  }

  Future<void> _nextQuestion() async {
    if (state.isFinished || state.isTimeOut || state.submitState.isLoading) {
      return;
    }

    if (state.currentIndex < state.questions.length - 1) {
      emit(state.copyWith(currentIndex: state.currentIndex + 1));
    } else if (state.currentIndex == state.questions.length - 1) {
      await _finishExam();
    }
  }

  void _backQuestion() {
    if (state.isFinished || state.isTimeOut || state.submitState.isLoading) {
      return;
    }

    if (state.currentIndex > 0) {
      emit(state.copyWith(currentIndex: state.currentIndex - 1));
    }
  }

  Future<void> _finishExam() async {
    if (state.isFinished || state.submitState.isLoading) return;

    _timer?.cancel();

    emit(state.copyWith(
      submitState: const BaseState(isLoading: true),
    ));

    final answerInputs = state.questions.map((q) {
      final selected = state.selectedAnswers[q.id] ?? [];
      final answerKey = selected.isNotEmpty ? selected.join(',') : '';
      return QuestionAnswerInput(
        questionId: q.id,
        correctKey: answerKey,
      );
    }).toList();

    final request = CheckAnswersRequest(answers: answerInputs);
    final response = await _submitExamAnswersUseCase(request);

    ExamResultEntity resultEntity;

    switch (response) {
      case SuccessBaseResponse<ExamResultEntity>():
        resultEntity = response.data;
        emit(state.copyWith(
          isFinished: true,
          submitState: BaseState(data: resultEntity),
          result: resultEntity,
        ));

      case ErrorBaseResponse<ExamResultEntity>():
        resultEntity = _computeLocalResult();
        emit(state.copyWith(
          isFinished: true,
          submitState: BaseState(data: resultEntity),
          result: resultEntity,
        ));
    }

    lastResultDetail = _buildExamResultDetail(resultEntity);

    _saveResultLocally(lastResultDetail!);
  }

  ExamResultDetailEntity _buildExamResultDetail(ExamResultEntity resultEntity) {
    final questionDetails = state.questions.map((q) {
      final selected = state.selectedAnswers[q.id] ?? [];
      final answerOptions = q.answers.map((a) {
        return AnswerOptionDetailEntity(
          key: a.key,
          text: a.answer,
        );
      }).toList();

      return QuestionResultDetailEntity(
        id: q.id,
        text: q.question,
        answers: answerOptions,
        selectedAnswers: selected,
        correctAnswer: q.correct,
      );
    }).toList();

    return ExamResultDetailEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      examId: examId,
      examTitle: examTitle.isNotEmpty ? examTitle : 'Exam',
      subjectName: subjectName.isNotEmpty ? subjectName : 'Subject',
      subjectIcon: subjectIcon.isNotEmpty ? subjectIcon : null,
      duration: _initialDurationMinutes,
      date: DateTime.now().toIso8601String(),
      score: resultEntity.score,
      correctCount: resultEntity.correct,
      wrongCount: resultEntity.wrong,
      totalQuestions: resultEntity.total,
      questions: questionDetails,
    );
  }

  Future<void> _saveResultLocally(ExamResultDetailEntity detail) async {
    try {
      final userId = await _authRepository.getUserId();
      if (userId == null || userId.isEmpty) return;

      await _saveLocalResultUseCase(userId, detail);
    } catch (_) {
    }
  }

  ExamResultEntity _computeLocalResult() {
    int correctCount = 0;
    for (final q in state.questions) {
      final selected = state.selectedAnswers[q.id] ?? [];
      if (selected.isNotEmpty &&
          q.correct != null &&
          selected.contains(q.correct)) {
        correctCount++;
      }
    }
    final total = state.questions.length;
    final wrongCount = total - correctCount;
    final score = total > 0 ? (correctCount / total) * 100 : 0;

    return ExamResultEntity(
      correct: correctCount,
      wrong: wrongCount,
      total: total,
      score: score,
    );
  }

  void _restartExam() {
    _timer?.cancel();

    final totalSeconds = _initialDurationMinutes * 60;

    emit(state.copyWith(
      currentIndex: 0,
      selectedAnswers: {},
      remainingSeconds: totalSeconds,
      isTimeOut: false,
      isFinished: false,
      result: null,
      submitState: const BaseState(),
    ));

    if (state.questions.isNotEmpty) {
      _startTimer();
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
