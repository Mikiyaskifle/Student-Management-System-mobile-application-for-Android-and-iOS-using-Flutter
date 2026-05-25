import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:student_management_system/core/enums/user_role.dart';
import 'package:student_management_system/core/utils/logger.dart';

// Theme Provider
final themeModeProvider = StateProvider<ThemeMode>((ref) {
  return ThemeMode.system;
});

// Connectivity Provider
final connectivityProvider = StreamProvider<ConnectivityResult>((ref) {
  return Connectivity().onConnectivityChanged;
});

// Shared Preferences Provider
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) async {
  return await SharedPreferences.getInstance();
});

// Auth State Provider
final authStateProvider = StateNotifierProvider<AuthStateNotifier, AuthState>(
  (ref) => AuthStateNotifier(ref),
);

class AuthState {
  final bool isAuthenticated;
  final UserRole? userRole;
  final String? userId;
  final String? userName;
  final String? userEmail;
  final bool isLoading;
  final String? error;

  const AuthState({
    this.isAuthenticated = false,
    this.userRole,
    this.userId,
    this.userName,
    this.userEmail,
    this.isLoading = false,
    this.error,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    UserRole? userRole,
    String? userId,
    String? userName,
    String? userEmail,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      userRole: userRole ?? this.userRole,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  bool get isStudent => userRole == UserRole.student;
  bool get isParent => userRole == UserRole.parent;
  bool get isTeacher => userRole == UserRole.teacher;
  bool get isAdmin => userRole == UserRole.admin;
}

class AuthStateNotifier extends StateNotifier<AuthState> {
  final Ref ref;

  AuthStateNotifier(this.ref) : super(const AuthState());

  Future<void> login({
    required String email,
    required String password,
    required UserRole role,
  }) async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      // TODO: Implement actual Firebase authentication
      state = state.copyWith(
        isAuthenticated: true,
        userRole: role,
        userId: 'user_${DateTime.now().millisecondsSinceEpoch}',
        userName: 'John Doe',
        userEmail: email,
        isLoading: false,
      );
      
      AppLogger.info('User logged in', error: {
        'email': email,
        'role': role.value,
        'userId': state.userId,
      });
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: 'Login failed: $error',
      );
      AppLogger.error('Login failed', error: error);
    }
  }

  Future<void> logout() async {
    try {
      state = state.copyWith(isLoading: true);
      
      // TODO: Implement actual logout logic
      await Future.delayed(const Duration(seconds: 1));
      
      state = const AuthState();
      
      AppLogger.info('User logged out');
    } catch (error) {
      state = state.copyWith(
        error: 'Logout failed: $error',
        isLoading: false,
      );
      AppLogger.error('Logout failed', error: error);
    }
  }

  Future<void> checkAuthStatus() async {
    try {
      state = state.copyWith(isLoading: true);
      
      // TODO: Check if user is authenticated
      await Future.delayed(const Duration(seconds: 1));
      
      // For now, set to not authenticated
      state = const AuthState(isLoading: false);
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: 'Auth check failed: $error',
      );
    }
  }
}

// User Data Provider
final userDataProvider = Provider.family<UserData, String>((ref, userId) {
  // TODO: Fetch user data from Firestore
  return UserData(
    id: userId,
    name: 'John Doe',
    email: 'john.doe@example.com',
    role: UserRole.student,
    avatarUrl: null,
  );
});

class UserData {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String? avatarUrl;

  const UserData({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.avatarUrl,
  });
}

// App State Provider
final appStateProvider = StateNotifierProvider<AppStateNotifier, AppState>(
  (ref) => AppStateNotifier(ref),
);

class AppState {
  final bool isInitialized;
  final bool hasCompletedOnboarding;
  final String? currentLanguage;
  final bool isDarkMode;
  final bool isBiometricEnabled;

  const AppState({
    this.isInitialized = false,
    this.hasCompletedOnboarding = false,
    this.currentLanguage = 'en',
    this.isDarkMode = false,
    this.isBiometricEnabled = false,
  });

  AppState copyWith({
    bool? isInitialized,
    bool? hasCompletedOnboarding,
    String? currentLanguage,
    bool? isDarkMode,
    bool? isBiometricEnabled,
  }) {
    return AppState(
      isInitialized: isInitialized ?? this.isInitialized,
      hasCompletedOnboarding: hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      currentLanguage: currentLanguage ?? this.currentLanguage,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      isBiometricEnabled: isBiometricEnabled ?? this.isBiometricEnabled,
    );
  }
}

class AppStateNotifier extends StateNotifier<AppState> {
  final Ref ref;

  AppStateNotifier(this.ref) : super(const AppState());

  Future<void> initialize() async {
    try {
      // Load app state from shared preferences
      final prefs = await ref.read(sharedPreferencesProvider.future);
      
      state = state.copyWith(
        isInitialized: true,
        hasCompletedOnboarding: prefs.getBool('has_completed_onboarding') ?? false,
        currentLanguage: prefs.getString('language') ?? 'en',
        isDarkMode: prefs.getBool('is_dark_mode') ?? false,
        isBiometricEnabled: prefs.getBool('is_biometric_enabled') ?? false,
      );
      
      AppLogger.info('App initialized', error: state);
    } catch (error) {
      AppLogger.error('App initialization failed', error: error);
      state = state.copyWith(isInitialized: true);
    }
  }

  Future<void> completeOnboarding() async {
    try {
      final prefs = await ref.read(sharedPreferencesProvider.future);
      await prefs.setBool('has_completed_onboarding', true);
      
      state = state.copyWith(hasCompletedOnboarding: true);
      AppLogger.info('Onboarding completed');
    } catch (error) {
      AppLogger.error('Failed to complete onboarding', error: error);
    }
  }

  Future<void> toggleTheme() async {
    try {
      final newDarkMode = !state.isDarkMode;
      final prefs = await ref.read(sharedPreferencesProvider.future);
      await prefs.setBool('is_dark_mode', newDarkMode);
      
      state = state.copyWith(isDarkMode: newDarkMode);
      AppLogger.info('Theme toggled', error: {'isDarkMode': newDarkMode});
    } catch (error) {
      AppLogger.error('Failed to toggle theme', error: error);
    }
  }

  Future<void> setLanguage(String languageCode) async {
    try {
      final prefs = await ref.read(sharedPreferencesProvider.future);
      await prefs.setString('language', languageCode);
      
      state = state.copyWith(currentLanguage: languageCode);
      AppLogger.info('Language changed', error: {'language': languageCode});
    } catch (error) {
      AppLogger.error('Failed to change language', error: error);
    }
  }

  Future<void> toggleBiometric() async {
    try {
      final newBiometricEnabled = !state.isBiometricEnabled;
      final prefs = await ref.read(sharedPreferencesProvider.future);
      await prefs.setBool('is_biometric_enabled', newBiometricEnabled);
      
      state = state.copyWith(isBiometricEnabled: newBiometricEnabled);
      AppLogger.info('Biometric toggled', error: {'isBiometricEnabled': newBiometricEnabled});
    } catch (error) {
      AppLogger.error('Failed to toggle biometric', error: error);
    }
  }
}

// Network Status Provider
final networkStatusProvider = Provider<bool>((ref) {
  final connectivity = ref.watch(connectivityProvider);
  return connectivity.when(
    data: (result) => result != ConnectivityResult.none,
    loading: () => true,
    error: (_, __) => false,
  );
});

// Loading State Provider
final loadingProvider = StateProvider<bool>((ref) => false);

// Error State Provider
final errorProvider = StateProvider<String?>((ref) => null);

// Clear error utility
void clearError(WidgetRef ref) {
  ref.read(errorProvider.notifier).state = null;
}

// Set error utility
void setError(WidgetRef ref, String error) {
  ref.read(errorProvider.notifier).state = error;
  AppLogger.error('App error occurred', error: error);
}