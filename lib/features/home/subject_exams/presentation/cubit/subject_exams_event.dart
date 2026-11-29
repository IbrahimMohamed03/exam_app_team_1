sealed class SubjectExamsEvent {}

class GetSubjectExamsEvent extends SubjectExamsEvent {
  final String subjectId;

  GetSubjectExamsEvent({
    required this.subjectId,
  });
}