import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:student_management_system/core/theme/app_theme.dart';
import 'package:student_management_system/core/utils/logger.dart';
import 'package:student_management_system/presentation/providers/app_providers.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      // Initialize app state
      await ref.read(appStateProvider.notifier).initialize();
      
      // Check auth status
      await ref.read(authStateProvider.notifier).checkAuthStatus();
      
      // Get app state
      final appState = ref.read(appStateProvider);
      final authState = ref.read(authStateProvider);
      
      // Navigate based on state
      await Future.delayed(const Duration(seconds: 2));
      
      if (!appState.hasCompletedOnboarding) {
        context.go('/onboarding');
      } else if (authState.isAuthenticated) {
        context.go('/dashboard');
      } else {
        context.go('/login');
      }
      
      AppLogger.info('App initialization completed');
    } catch (error, stackTrace) {
      AppLogger.error('App initialization failed', error: error, stackTrace: stackTrace);
      // Fallback to login screen
      await Future.delayed(const Duration(seconds: 2));
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App Logo/Icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Center(
                child: Lottie.asset(
                  'assets/animations/education.json',
                  width: 80,
                  height: 80,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 32),
            
            // App Name
            Text(
              'EduSys',
              style: GoogleFonts.inter(
                fontSize: 36,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            
            // Tagline
            Text(
              'Student Management System',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Colors.white.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 48),
            
            // Loading Indicator
            SizedBox(
              width: 40,
              height: 40,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                strokeWidth: 3,
              ),
            ),
            const SizedBox(height: 24),
            
            // Loading Text
            Text(
              'Initializing...',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 32),
            
            // Version Info
            Text(
              'Version 1.0.0',
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Colors.white.withOpacity(0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}