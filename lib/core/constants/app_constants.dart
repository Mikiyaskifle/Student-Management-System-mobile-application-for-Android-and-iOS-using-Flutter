class AppConstants {
  // App Info
  static const String appName = 'EduSys';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';
  
  // API Constants
  static const String baseUrl = 'https://api.edusys.com/v1';
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
  
  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userDataKey = 'user_data';
  static const String themeModeKey = 'theme_mode';
  static const String languageKey = 'app_language';
  static const String fcmTokenKey = 'fcm_token';
  
  // Firebase Collections
  static const String usersCollection = 'users';
  static const String studentsCollection = 'students';
  static const String parentsCollection = 'parents';
  static const String teachersCollection = 'teachers';
  static const String adminsCollection = 'admins';
  static const String classesCollection = 'classes';
  static const String subjectsCollection = 'subjects';
  static const String attendanceCollection = 'attendance';
  static const String assignmentsCollection = 'assignments';
  static const String gradesCollection = 'grades';
  static const String announcementsCollection = 'announcements';
  static const String messagesCollection = 'messages';
  static const String notificationsCollection = 'notifications';
  static const String feesCollection = 'fees';
  static const String reportsCollection = 'reports';
  
  // User Roles
  static const String roleStudent = 'student';
  static const String roleParent = 'parent';
  static const String roleTeacher = 'teacher';
  static const String roleAdmin = 'admin';
  
  // Validation Constants
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 32;
  static const int minNameLength = 2;
  static const int maxNameLength = 50;
  static const int minPhoneLength = 10;
  static const int maxPhoneLength = 15;
  
  // Date Formats
  static const String dateFormat = 'dd/MM/yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';
  static const String apiDateFormat = 'yyyy-MM-dd';
  static const String apiDateTimeFormat = 'yyyy-MM-ddTHH:mm:ssZ';
  
  // File Constants
  static const int maxFileSize = 10 * 1024 * 1024; // 10MB
  static const List<String> allowedImageTypes = ['jpg', 'jpeg', 'png', 'gif'];
  static const List<String> allowedDocumentTypes = ['pdf', 'doc', 'docx', 'txt'];
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Cache Constants
  static const int cacheDuration = 300; // 5 minutes in seconds
  static const int authCacheDuration = 86400; // 24 hours in seconds
  
  // Notification Channels
  static const String generalChannel = 'general';
  static const String academicChannel = 'academic';
  static const String emergencyChannel = 'emergency';
  
  // Analytics Events
  static const String loginEvent = 'login';
  static const String logoutEvent = 'logout';
  static const String signupEvent = 'signup';
  static const String viewDashboardEvent = 'view_dashboard';
  static const String viewGradesEvent = 'view_grades';
  static const String viewAttendanceEvent = 'view_attendance';
  static const String submitAssignmentEvent = 'submit_assignment';
  static const String sendMessageEvent = 'send_message';
  
  // Error Messages
  static const String networkError = 'No internet connection';
  static const String serverError = 'Server error occurred';
  static const String authError = 'Authentication failed';
  static const String permissionError = 'Permission denied';
  static const String validationError = 'Validation failed';
  static const String unknownError = 'Unknown error occurred';
  
  // Success Messages
  static const String loginSuccess = 'Login successful';
  static const String logoutSuccess = 'Logout successful';
  static const String updateSuccess = 'Update successful';
  static const String deleteSuccess = 'Delete successful';
  static const String uploadSuccess = 'Upload successful';
  
  // Localization
  static const String defaultLanguage = 'en';
  static const List<String> supportedLanguages = ['en', 'es', 'fr', 'ar'];
  
  // Feature Flags
  static const bool enableAnalytics = true;
  static const bool enableCrashReporting = true;
  static const bool enablePerformanceMonitoring = true;
  static const bool enableOfflineMode = true;
  static const bool enableBiometricAuth = true;
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 12.0;
  static const double defaultElevation = 2.0;
  static const double defaultIconSize = 24.0;
  
  // Animation Durations
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration fastAnimationDuration = Duration(milliseconds: 150);
  static const Duration slowAnimationDuration = Duration(milliseconds: 500);
}