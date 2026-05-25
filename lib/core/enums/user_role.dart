enum UserRole {
  student('student', 'Student'),
  parent('parent', 'Parent'),
  teacher('teacher', 'Teacher'),
  admin('admin', 'Administrator');

  final String value;
  final String displayName;

  const UserRole(this.value, this.displayName);

  static UserRole fromString(String value) {
    return UserRole.values.firstWhere(
      (role) => role.value == value,
      orElse: () => UserRole.student,
    );
  }

  static List<UserRole> get allRoles => UserRole.values;

  bool get isStudent => this == UserRole.student;
  bool get isParent => this == UserRole.parent;
  bool get isTeacher => this == UserRole.teacher;
  bool get isAdmin => this == UserRole.admin;

  String get icon {
    switch (this) {
      case UserRole.student:
        return '🎓';
      case UserRole.parent:
        return '👨‍👩‍👧‍👦';
      case UserRole.teacher:
        return '👨‍🏫';
      case UserRole.admin:
        return '👨‍💼';
    }
  }

  List<UserRole> get accessibleRoles {
    switch (this) {
      case UserRole.admin:
        return UserRole.values;
      case UserRole.teacher:
        return [UserRole.student, UserRole.parent, UserRole.teacher];
      case UserRole.parent:
        return [UserRole.student, UserRole.parent];
      case UserRole.student:
        return [UserRole.student];
    }
  }
}