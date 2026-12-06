import 'package:exam_app_team_1/config/entities/subject_entity.dart';

class PaginatedSubjects {
  final List<SubjectEntity> subjects;
  final int currentPage;
  final int numberOfPages;

  PaginatedSubjects({
    required this.subjects,
    required this.currentPage,
    required this.numberOfPages,
  });
}