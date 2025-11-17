part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

final class OnKeyboardTapEvent extends AuthEvent {
  final String value;
  final String pin;
  OnKeyboardTapEvent(this.pin, {required this.value});
}

final class OnBackspaceEvent extends AuthEvent {
  final String pin;
  OnBackspaceEvent(this.pin);
}

final class OnClearEvent extends AuthEvent {
  final String pin;
  OnClearEvent(this.pin);
}

final class RegisterEvent extends AuthEvent {}

final class LoginEvent extends AuthEvent {
  // final String email;
  // final String password;
  // LoginEvent(this.email, this.password);
}

final class LoginVerifyEvent extends AuthEvent {
  final String email;
  final String otp;
  LoginVerifyEvent({required this.email, required this.otp});
}

final class VerifyEvent extends AuthEvent {
  final String email;
  final String? userName;
  final String? password;
  final String otp;

  VerifyEvent(
      {required this.email, required this.otp, this.userName, this.password});
}

final class PasswordVisibilityEvent extends AuthEvent {}
final class ConfirmPassVisibilityEvent extends AuthEvent {}
