import 'package:exam_app_team_1/features/home/questions/domain/entities/question_entity.dart';

sealed class ExamEvents {}

final class LoadQuestionsEvent extends ExamEvents {
  final String examId;
  final int durationMinutes;
  final String examTitle;
  final String subjectName;
  final String subjectIcon;

  LoadQuestionsEvent({
    required this.examId,
    required this.durationMinutes,
    this.examTitle = '',
    this.subjectName = '',
    this.subjectIcon = '',
  });
}

final class SelectAnswerEvent extends ExamEvents {
  final String questionId;
  final String answerKey;
  final QuestionType questionType;

  SelectAnswerEvent({
    required this.questionId,
    required this.answerKey,
    required this.questionType,
  });
}

final class NextQuestionEvent extends ExamEvents {}

final class BackQuestionEvent extends ExamEvents {}

final class TimerTickEvent extends ExamEvents {
  final int remainingSeconds;

  TimerTickEvent({required this.remainingSeconds});
}

final class FinishExamEvent extends ExamEvents {}

final class RestartExamEvent extends ExamEvents {}
