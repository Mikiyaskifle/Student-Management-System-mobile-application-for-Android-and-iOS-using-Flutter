import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:student_management_system/core/enums/user_role.dart';
import 'package:student_management_system/features/auth/presentation/screens/login_screen.dart';
import 'package:student_management_system/features/auth/presentation/screens/register_screen.dart';
import 'package:student_management_system/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:student_management_system/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:student_management_system/features/student/presentation/screens/student_dashboard_screen.dart';
import 'package:student_management_system/features/parent/presentation/screens/parent_dashboard_screen.dart';
import 'package:student_management_system/features/teacher/presentation/screens/teacher_dashboard_screen.dart';
import 'package:student_management_system/features/admin/presentation/screens/admin_dashboard_screen.dart';
import 'package:student_management_system/features/shared/presentation/screens/splash_screen.dart';
import 'package:student_management_system/features/shared/presentation/screens/onboarding_screen.dart';
import 'package:student_management_system/features/shared/presentation/screens/profile_screen.dart';
import 'package:student_management_system/features/shared/presentation/screens/settings_screen.dart';
import 'package:student_management_system/features/shared/presentation/screens/not_found_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    debugLogDiagnostics: true,
    routes: [
      // Splash Screen
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),

      // Onboarding
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      // Auth Routes
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        name: 'forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      // Main Dashboard (Role-based)
      GoRoute(
        path: '/dashboard',
        name: 'dashboard',
        builder: (context, state) => const DashboardScreen(),
        routes: [
          // Student Routes
          GoRoute(
            path: 'student',
            name: 'student-dashboard',
            builder: (context, state) => const StudentDashboardScreen(),
          ),

          // Parent Routes
          GoRoute(
            path: 'parent',
            name: 'parent-dashboard',
            builder: (context, state) => const ParentDashboardScreen(),
          ),

          // Teacher Routes
          GoRoute(
            path: 'teacher',
            name: 'teacher-dashboard',
            builder: (context, state) => const TeacherDashboardScreen(),
          ),

          // Admin Routes
          GoRoute(
            path: 'admin',
            name: 'admin-dashboard',
            builder: (context, state) => const AdminDashboardScreen(),
          ),
        ],
      ),

      // Shared Routes
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),

      // 404 Route
      GoRoute(
        path: '/not-found',
        name: 'not-found',
        builder: (context, state) => const NotFoundScreen(),
      ),
    ],
    errorBuilder: (context, state) => const NotFoundScreen(),
    redirect: (context, state) {
      // Add authentication and role-based redirection logic here
      // This will be implemented with auth provider
      return null;
    },
  );
});

class RoutePaths {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String dashboard = '/dashboard';
  static const String studentDashboard = '/dashboard/student';
  static const String parentDashboard = '/dashboard/parent';
  static const String teacherDashboard = '/dashboard/teacher';
  static const String adminDashboard = '/dashboard/admin';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String notFound = '/not-found';
}

class RouteNames {
  static const String splash = 'splash';
  static const String onboarding = 'onboarding';
  static const String login = 'login';
  static const String register = 'register';
  static const String forgotPassword = 'forgot-password';
  static const String dashboard = 'dashboard';
  static const String studentDashboard = 'student-dashboard';
  static const String parentDashboard = 'parent-dashboard';
  static const String teacherDashboard = 'teacher-dashboard';
  static const String adminDashboard = 'admin-dashboard';
  static const String profile = 'profile';
  static const String settings = 'settings';
  static const String notFound = 'not-found';
}

extension GoRouterExtension on GoRouter {
  void navigateToDashboard(UserRole role) {
    switch (role) {
      case UserRole.student:
        go(RoutePaths.studentDashboard);
        break;
      case UserRole.parent:
        go(RoutePaths.parentDashboard);
        break;
      case UserRole.teacher:
        go(RoutePaths.teacherDashboard);
        break;
      case UserRole.admin:
        go(RoutePaths.adminDashboard);
        break;
    }
  }

  void navigateToAuth() {
    go(RoutePaths.login);
  }

  void navigateToProfile() {
    go(RoutePaths.profile);
  }

  void navigateToSettings() {
    go(RoutePaths.settings);
  }

  void navigateBack() {
    pop();
  }

  void navigateToNotFound() {
    go(RoutePaths.notFound);
  }
}