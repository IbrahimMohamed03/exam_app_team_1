class ExamResultEntity {
  final int correct;
  final int wrong;
  final int total;
  final num score;

  const ExamResultEntity({
    required this.correct,
    required this.wrong,
    required this.total,
    required this.score,
  });
}
