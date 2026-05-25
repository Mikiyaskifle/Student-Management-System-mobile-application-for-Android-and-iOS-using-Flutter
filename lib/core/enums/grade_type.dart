enum GradeType {
  exam('exam', 'Exam'),
  quiz('quiz', 'Quiz'),
  assignment('assignment', 'Assignment'),
  project('project', 'Project'),
  participation('participation', 'Participation'),
  finalExam('final_exam', 'Final Exam'),
  midterm('midterm', 'Midterm'),
  homework('homework', 'Homework');

  final String value;
  final String displayName;

  const GradeType(this.value, this.displayName);

  static GradeType fromString(String value) {
    return GradeType.values.firstWhere(
      (type) => type.value == value,
      orElse: () => GradeType.assignment,
    );
  }

  double get maxScore {
    switch (this) {
      case GradeType.exam:
        return 100.0;
      case GradeType.finalExam:
        return 100.0;
      case GradeType.midterm:
        return 50.0;
      case GradeType.quiz:
        return 20.0;
      case GradeType.assignment:
        return 10.0;
      case GradeType.project:
        return 30.0;
      case GradeType.participation:
        return 10.0;
      case GradeType.homework:
        return 5.0;
    }
  }

  double get passingScore {
    switch (this) {
      case GradeType.exam:
      case GradeType.finalExam:
        return 40.0;
      case GradeType.midterm:
        return 20.0;
      case GradeType.quiz:
        return 8.0;
      case GradeType.assignment:
        return 4.0;
      case GradeType.project:
        return 12.0;
      case GradeType.participation:
        return 4.0;
      case GradeType.homework:
        return 2.0;
    }
  }

  String get icon {
    switch (this) {
      case GradeType.exam:
        return '📝';
      case GradeType.quiz:
        return '📋';
      case GradeType.assignment:
        return '📄';
      case GradeType.project:
        return '📊';
      case GradeType.participation:
        return '💬';
      case GradeType.finalExam:
        return '🏆';
      case GradeType.midterm:
        return '📈';
      case GradeType.homework:
        return '📚';
    }
  }
}