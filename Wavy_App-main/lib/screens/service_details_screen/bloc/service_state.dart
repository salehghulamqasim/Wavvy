part of 'service_bloc.dart';

@immutable
sealed class ServiceState {}

final class ServiceInitial extends ServiceState {}

final class LoadingState extends ServiceState {}

class SuccessState extends ServiceState {}

final class ErrorState extends ServiceState {
  final String msg;
  ErrorState({required this.msg});
}
