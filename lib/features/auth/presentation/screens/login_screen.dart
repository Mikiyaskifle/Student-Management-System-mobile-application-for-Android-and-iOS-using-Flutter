import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:formz/formz.dart';
import 'package:student_management_system/core/theme/app_theme.dart';
import 'package:student_management_system/core/enums/user_role.dart';
import 'package:student_management_system/core/utils/logger.dart';
import 'package:student_management_system/features/auth/presentation/providers/auth_providers.dart';
import 'package:student_management_system/features/auth/presentation/widgets/auth_form_fields.dart';
import 'package:student_management_system/features/shared/presentation/widgets/app_button.dart';
import 'package:student_management_system/features/shared/presentation/widgets/app_card.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final loginForm = ref.watch(loginFormProvider);
    final loginFormNotifier = ref.read(loginFormProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back Button
              IconButton(
                onPressed: () => context.go('/splash'),
                icon: const Icon(Icons.arrow_back),
                color: AppTheme.primaryColor,
              ),
              const SizedBox(height: 24),
              
              // Header
              Text(
                'Welcome Back',
                style: GoogleFonts.inter(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Sign in to your account',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 48),
              
              // Login Form
              AppCard(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Email Field
                      AuthEmailField(
                        initialValue: loginForm.email.value,
                        onChanged: (value) => loginFormNotifier.onEmailChanged(value),
                        errorText: loginForm.email.displayError?.text,
                      ),
                      const SizedBox(height: 20),
                      
                      // Password Field
                      AuthPasswordField(
                        initialValue: loginForm.password.value,
                        onChanged: (value) => loginFormNotifier.onPasswordChanged(value),
                        obscureText: _obscurePassword,
                        onToggleObscure: () => setState(() => _obscurePassword = !_obscurePassword),
                        errorText: loginForm.password.displayError?.text,
                      ),
                      const SizedBox(height: 16),
                      
                      // Remember Me & Forgot Password
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Checkbox(
                                value: loginForm.rememberMe,
                                onChanged: (value) => loginFormNotifier.onRememberMeChanged(value ?? false),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              Text(
                                'Remember me',
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          TextButton(
                            onPressed: () => context.go('/forgot-password'),
                            child: Text(
                              'Forgot Password?',
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      
                      // Role Selection
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Select Role',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: UserRole.values.map((role) {
                              final isSelected = loginForm.role == role;
                              return ChoiceChip(
                                label: Text(
                                  role.displayName,
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: isSelected ? Colors.white : Theme.of(context).colorScheme.onSurface,
                                  ),
                                ),
                                selected: isSelected,
                                onSelected: (selected) {
                                  if (selected) {
                                    loginFormNotifier.onRoleChanged(role);
                                  }
                                },
                                backgroundColor: Theme.of(context).colorScheme.surface,
                                selectedColor: AppTheme.primaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  side: BorderSide(
                                    color: isSelected ? AppTheme.primaryColor : Colors.grey.shade300,
                                    width: 1,
                                  ),
                                ),
                                avatar: Text(
                                  role.icon,
                                  style: const TextStyle(fontSize: 16),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      
                      // Login Button
                      AppButton.primary(
                        onPressed: authState.isLoading ? null : _onLogin,
                        isLoading: authState.isLoading,
                        child: const Text('Sign In'),
                      ),
                      const SizedBox(height: 24),
                      
                      // Error Message
                      if (authState.error != null)
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.errorColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.error_outline,
                                color: AppTheme.errorColor,
                                size: 20,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  authState.error!,
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: AppTheme.errorColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              
              // Divider
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: Theme.of(context).dividerTheme.color,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Or continue with',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: Theme.of(context).dividerTheme.color,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // Social Login Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSocialButton(
                    icon: Icons.g_mobiledata,
                    color: const Color(0xFFDB4437),
                    onPressed: () => _onSocialLogin('google'),
                  ),
                  const SizedBox(width: 16),
                  _buildSocialButton(
                    icon: Icons.apple,
                    color: Colors.black,
                    onPressed: () => _onSocialLogin('apple'),
                  ),
                  const SizedBox(width: 16),
                  _buildSocialButton(
                    icon: Icons.facebook,
                    color: const Color(0xFF4267B2),
                    onPressed: () => _onSocialLogin('facebook'),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              
              // Sign Up Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.go('/register'),
                    child: Text(
                      'Sign Up',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).dividerTheme.color!,
          width: 1,
        ),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(
          icon,
          color: color,
          size: 24,
        ),
      ),
    );
  }

  Future<void> _onLogin() async {
    if (_formKey.currentState?.validate() ?? false) {
      final loginForm = ref.read(loginFormProvider);
      final loginFormNotifier = ref.read(loginFormProvider.notifier);
      
      try {
        await ref.read(authStateProvider.notifier).login(
          email: loginForm.email.value,
          password: loginForm.password.value,
          role: loginForm.role,
        );
        
        // Navigate to dashboard on success
        final authState = ref.read(authStateProvider);
        if (authState.isAuthenticated) {
          context.go('/dashboard');
        }
      } catch (error) {
        AppLogger.error('Login failed', error: error);
      }
    } else {
      // Mark all fields as touched to show errors
      ref.read(loginFormProvider.notifier).validateForm();
    }
  }

  Future<void> _onSocialLogin(String provider) async {
    AppLogger.info('Social login attempted', error: {'provider': provider});
    // TODO: Implement social login
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$provider login coming soon!'),
        backgroundColor: AppTheme.primaryColor,
      ),
    );
  }
}