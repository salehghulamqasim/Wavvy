part of 'salons_bloc.dart';

@immutable
sealed class SalonsState {}

final class SalonsInitial extends SalonsState {}

final class LoadingState extends SalonsState {}

final class SuccessState extends SalonsState {
}

final class ServiceSuccessState extends SalonsState {
  final List<ServiceModel> service;
  final List<SalonModel> salon;
  ServiceSuccessState( {required this.service, required this.salon,});
}

final class ErrorState extends SalonsState {
  final String msg;
  ErrorState({required this.msg});
}