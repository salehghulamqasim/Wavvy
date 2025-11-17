part of 'booking_bloc.dart';

@immutable
sealed class BookingState {}

final class BookingInitial extends BookingState {}


final class LoadingState extends BookingState {}

final class SuccessState extends BookingState {
}


final class ErrorState extends BookingState {
  final String msg;
  ErrorState({required this.msg});
}