class AnswerOptionDetailEntity {
  final String key;
  final String text;

  const AnswerOptionDetailEntity({
    required this.key,
    required this.text,
  });
}

class QuestionResultDetailEntity {
  final String id;
  final String text;
  final List<AnswerOptionDetailEntity> answers;
  final List<String> selectedAnswers;
  final String? correctAnswer;

  const QuestionResultDetailEntity({
    required this.id,
    required this.text,
    required this.answers,
    required this.selectedAnswers,
    this.correctAnswer,
  });
}

class ExamResultDetailEntity {
  final String id;
  final String examId;
  final String examTitle;
  final String subjectName;
  final String? subjectIcon;
  final int duration;
  final String date;
  final num score;
  final int correctCount;
  final int wrongCount;
  final int totalQuestions;
  final List<QuestionResultDetailEntity> questions;

  const ExamResultDetailEntity({
    required this.id,
    required this.examId,
    required this.examTitle,
    required this.subjectName,
    this.subjectIcon,
    required this.duration,
    required this.date,
    required this.score,
    required this.correctCount,
    required this.wrongCount,
    required this.totalQuestions,
    required this.questions,
  });
}
