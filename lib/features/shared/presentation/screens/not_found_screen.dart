import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:student_management_system/core/theme/app_theme.dart';
import 'package:student_management_system/features/shared/presentation/widgets/app_button.dart';
import 'package:lottie/lottie.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animation
              Lottie.asset(
                'assets/animations/404.json',
                width: 300,
                height: 300,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 40),
              
              // Title
              Text(
                'Page Not Found',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              
              // Description
              Text(
                'The page you are looking for doesn\'t exist or has been moved.',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),
              
              // Action Buttons
              Column(
                children: [
                  AppButton.primary(
                    onPressed: () => context.go('/dashboard'),
                    fullWidth: true,
                    child: const Text('Go to Dashboard'),
                  ),
                  const SizedBox(height: 12),
                  AppButton.outlined(
                    onPressed: () => context.go('/'),
                    fullWidth: true,
                    child: const Text('Go to Home'),
                  ),
                  const SizedBox(height: 12),
                  AppButton.text(
                    onPressed: () => context.pop(),
                    child: const Text('Go Back'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

extension on AppButton {
  static Widget text({
    required VoidCallback? onPressed,
    required Widget child,
    bool isLoading = false,
    bool isDisabled = false,
    Color? color,
  }) {
    return TextButton(
      onPressed: onPressed,
      child: child,
      style: TextButton.styleFrom(
        foregroundColor: color ?? AppTheme.primaryColor,
      ),
    );
  }
}