class ExamScreenArgs {
  final String examId;
  final int durationMinutes;
  final String examTitle;
  final String subjectName;
  final String subjectIcon;

  const ExamScreenArgs({
    required this.examId,
    required this.durationMinutes,
    required this.examTitle,
    this.subjectName = '',
    this.subjectIcon = '',
  });
}
