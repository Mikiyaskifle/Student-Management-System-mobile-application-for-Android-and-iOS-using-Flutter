enum AttendanceStatus {
  present('present', 'Present', 0xFF4CAF50),
  absent('absent', 'Absent', 0xFFF44336),
  late('late', 'Late', 0xFFFF9800),
  excused('excused', 'Excused', 0xFF2196F3),
  holiday('holiday', 'Holiday', 0xFF9C27B0);

  final String value;
  final String displayName;
  final int color;

  const AttendanceStatus(this.value, this.displayName, this.color);

  static AttendanceStatus fromString(String value) {
    return AttendanceStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => AttendanceStatus.absent,
    );
  }

  Color get colorValue => Color(color);

  String get icon {
    switch (this) {
      case AttendanceStatus.present:
        return '✅';
      case AttendanceStatus.absent:
        return '❌';
      case AttendanceStatus.late:
        return '⏰';
      case AttendanceStatus.excused:
        return '📝';
      case AttendanceStatus.holiday:
        return '🎉';
    }
  }
}