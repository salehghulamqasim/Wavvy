part of 'auth_bloc.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class PinState extends AuthState {
  final String pin;
  PinState({required this.pin});
}

final class LoadingState extends AuthState {}

final class SuccessState extends AuthState {}

final class ErrorState extends AuthState {
  final String msg;
  ErrorState({required this.msg});
}

final class PasswordVisibilityState extends AuthState {
  final bool isPasswordVisible;
  PasswordVisibilityState(this.isPasswordVisible);
}

final class ConfirmPassVisibilityState extends AuthState {
  final bool isConfirmPassVisible;
  ConfirmPassVisibilityState(this.isConfirmPassVisible);
}

