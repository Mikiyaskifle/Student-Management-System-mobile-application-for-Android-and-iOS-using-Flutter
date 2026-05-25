import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';
import 'package:student_management_system/core/enums/user_role.dart';
import 'package:student_management_system/core/utils/logger.dart';

// Login Form Provider
final loginFormProvider = StateNotifierProvider<LoginFormNotifier, LoginFormState>(
  (ref) => LoginFormNotifier(),
);

class LoginFormState {
  final Email email;
  final Password password;
  final UserRole role;
  final bool rememberMe;
  final FormzSubmissionStatus submissionStatus;
  final String? error;

  const LoginFormState({
    this.email = const Email.pure(),
    this.password = const Password.pure(),
    this.role = UserRole.student,
    this.rememberMe = false,
    this.submissionStatus = FormzSubmissionStatus.initial,
    this.error,
  });

  LoginFormState copyWith({
    Email? email,
    Password? password,
    UserRole? role,
    bool? rememberMe,
    FormzSubmissionStatus? submissionStatus,
    String? error,
  }) {
    return LoginFormState(
      email: email ?? this.email,
      password: password ?? this.password,
      role: role ?? this.role,
      rememberMe: rememberMe ?? this.rememberMe,
      submissionStatus: submissionStatus ?? this.submissionStatus,
      error: error ?? this.error,
    );
  }

  bool get isValid => email.isValid && password.isValid;
}

class LoginFormNotifier extends StateNotifier<LoginFormState> {
  LoginFormNotifier() : super(const LoginFormState());

  void onEmailChanged(String value) {
    final email = Email.dirty(value);
    state = state.copyWith(
      email: email,
      error: null,
    );
  }

  void onPasswordChanged(String value) {
    final password = Password.dirty(value);
    state = state.copyWith(
      password: password,
      error: null,
    );
  }

  void onRoleChanged(UserRole role) {
    state = state.copyWith(role: role);
  }

  void onRememberMeChanged(bool value) {
    state = state.copyWith(rememberMe: value);
  }

  void validateForm() {
    final email = Email.dirty(state.email.value);
    final password = Password.dirty(state.password.value);
    
    state = state.copyWith(
      email: email,
      password: password,
    );
  }

  void reset() {
    state = const LoginFormState();
  }
}

// Registration Form Provider
final registrationFormProvider = StateNotifierProvider<RegistrationFormNotifier, RegistrationFormState>(
  (ref) => RegistrationFormNotifier(),
);

class RegistrationFormState {
  final Email email;
  final Password password;
  final ConfirmPassword confirmPassword;
  final FirstName firstName;
  final LastName lastName;
  final PhoneNumber phoneNumber;
  final UserRole role;
  final bool acceptTerms;
  final FormzSubmissionStatus submissionStatus;
  final String? error;

  const RegistrationFormState({
    this.email = const Email.pure(),
    this.password = const Password.pure(),
    this.confirmPassword = const ConfirmPassword.pure(),
    this.firstName = const FirstName.pure(),
    this.lastName = const LastName.pure(),
    this.phoneNumber = const PhoneNumber.pure(),
    this.role = UserRole.student,
    this.acceptTerms = false,
    this.submissionStatus = FormzSubmissionStatus.initial,
    this.error,
  });

  RegistrationFormState copyWith({
    Email? email,
    Password? password,
    ConfirmPassword? confirmPassword,
    FirstName? firstName,
    LastName? lastName,
    PhoneNumber? phoneNumber,
    UserRole? role,
    bool? acceptTerms,
    FormzSubmissionStatus? submissionStatus,
    String? error,
  }) {
    return RegistrationFormState(
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      role: role ?? this.role,
      acceptTerms: acceptTerms ?? this.acceptTerms,
      submissionStatus: submissionStatus ?? this.submissionStatus,
      error: error ?? this.error,
    );
  }

  bool get isValid => email.isValid && 
    password.isValid && 
    confirmPassword.isValid && 
    firstName.isValid && 
    lastName.isValid && 
    phoneNumber.isValid && 
    acceptTerms;
}

class RegistrationFormNotifier extends StateNotifier<RegistrationFormState> {
  RegistrationFormNotifier() : super(const RegistrationFormState());

  void onEmailChanged(String value) {
    final email = Email.dirty(value);
    state = state.copyWith(
      email: email,
      error: null,
    );
  }

  void onPasswordChanged(String value) {
    final password = Password.dirty(value);
    final confirmPassword = ConfirmPassword.dirty(
      state.confirmPassword.value,
      password: value,
    );
    state = state.copyWith(
      password: password,
      confirmPassword: confirmPassword,
      error: null,
    );
  }

  void onConfirmPasswordChanged(String value) {
    final confirmPassword = ConfirmPassword.dirty(
      value,
      password: state.password.value,
    );
    state = state.copyWith(
      confirmPassword: confirmPassword,
      error: null,
    );
  }

  void onFirstNameChanged(String value) {
    final firstName = FirstName.dirty(value);
    state = state.copyWith(
      firstName: firstName,
      error: null,
    );
  }

  void onLastNameChanged(String value) {
    final lastName = LastName.dirty(value);
    state = state.copyWith(
      lastName: lastName,
      error: null,
    );
  }

  void onPhoneNumberChanged(String value) {
    final phoneNumber = PhoneNumber.dirty(value);
    state = state.copyWith(
      phoneNumber: phoneNumber,
      error: null,
    );
  }

  void onRoleChanged(UserRole role) {
    state = state.copyWith(role: role);
  }

  void onAcceptTermsChanged(bool value) {
    state = state.copyWith(acceptTerms: value);
  }

  void validateForm() {
    final email = Email.dirty(state.email.value);
    final password = Password.dirty(state.password.value);
    final confirmPassword = ConfirmPassword.dirty(
      state.confirmPassword.value,
      password: state.password.value,
    );
    final firstName = FirstName.dirty(state.firstName.value);
    final lastName = LastName.dirty(state.lastName.value);
    final phoneNumber = PhoneNumber.dirty(state.phoneNumber.value);
    
    state = state.copyWith(
      email: email,
      password: password,
      confirmPassword: confirmPassword,
      firstName: firstName,
      lastName: lastName,
      phoneNumber: phoneNumber,
    );
  }

  void reset() {
    state = const RegistrationFormState();
  }
}

// Formz Inputs
class Email extends FormzInput<String, String> {
  const Email.pure() : super.pure('');
  const Email.dirty([String value = '']) : super.dirty(value);

  static final _emailRegex = RegExp(
    r'^[a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)*$',
  );

  @override
  String? validator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!_emailRegex.hasMatch(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }
}

class Password extends FormzInput<String, String> {
  const Password.pure() : super.pure('');
  const Password.dirty([String value = '']) : super.dirty(value);

  @override
  String? validator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }
    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain at least one lowercase letter';
    }
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number';
    }
    return null;
  }
}

class ConfirmPassword extends FormzInput<String, String> {
  const ConfirmPassword.pure({this.password = ''}) : super.pure('');
  const ConfirmPassword.dirty(String value, {this.password = ''}) : super.dirty(value);

  final String password;

  @override
  String? validator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }
}

class FirstName extends FormzInput<String, String> {
  const FirstName.pure() : super.pure('');
  const FirstName.dirty([String value = '']) : super.dirty(value);

  @override
  String? validator(String? value) {
    if (value == null || value.isEmpty) {
      return 'First name is required';
    }
    if (value.length < 2) {
      return 'First name must be at least 2 characters';
    }
    return null;
  }
}

class LastName extends FormzInput<String, String> {
  const LastName.pure() : super.pure('');
  const LastName.dirty([String value = '']) : super.dirty(value);

  @override
  String? validator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Last name is required';
    }
    if (value.length < 2) {
      return 'Last name must be at least 2 characters';
    }
    return null;
  }
}

class PhoneNumber extends FormzInput<String, String> {
  const PhoneNumber.pure() : super.pure('');
  const PhoneNumber.dirty([String value = '']) : super.dirty(value);

  static final _phoneRegex = RegExp(r'^[0-9]{10,15}$');

  @override
  String? validator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    if (!_phoneRegex.hasMatch(value)) {
      return 'Please enter a valid phone number (10-15 digits)';
    }
    return null;
  }
}

// Forgot Password Provider
final forgotPasswordProvider = StateNotifierProvider<ForgotPasswordNotifier, ForgotPasswordState>(
  (ref) => ForgotPasswordNotifier(),
);

class ForgotPasswordState {
  final Email email;
  final FormzSubmissionStatus submissionStatus;
  final String? error;
  final bool success;

  const ForgotPasswordState({
    this.email = const Email.pure(),
    this.submissionStatus = FormzSubmissionStatus.initial,
    this.error,
    this.success = false,
  });

  ForgotPasswordState copyWith({
    Email? email,
    FormzSubmissionStatus? submissionStatus,
    String? error,
    bool? success,
  }) {
    return ForgotPasswordState(
      email: email ?? this.email,
      submissionStatus: submissionStatus ?? this.submissionStatus,
      error: error ?? this.error,
      success: success ?? this.success,
    );
  }
}

class ForgotPasswordNotifier extends StateNotifier<ForgotPasswordState> {
  ForgotPasswordNotifier() : super(const ForgotPasswordState());

  void onEmailChanged(String value) {
    final email = Email.dirty(value);
    state = state.copyWith(
      email: email,
      error: null,
    );
  }

  Future<void> submit() async {
    if (!state.email.isValid) {
      state = state.copyWith(
        email: Email.dirty(state.email.value),
        error: 'Please enter a valid email',
      );
      return;
    }

    try {
      state = state.copyWith(
        submissionStatus: FormzSubmissionStatus.inProgress,
        error: null,
      );

      // TODO: Implement forgot password API call
      await Future.delayed(const Duration(seconds: 2));

      state = state.copyWith(
        submissionStatus: FormzSubmissionStatus.success,
        success: true,
      );

      AppLogger.info('Password reset email sent', error: {'email': state.email.value});
    } catch (error) {
      state = state.copyWith(
        submissionStatus: FormzSubmissionStatus.failure,
        error: 'Failed to send reset email. Please try again.',
      );
      AppLogger.error('Password reset failed', error: error);
    }
  }

  void reset() {
    state = const ForgotPasswordState();
  }
}