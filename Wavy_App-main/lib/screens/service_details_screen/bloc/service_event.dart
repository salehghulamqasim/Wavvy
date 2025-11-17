part of 'service_bloc.dart';

@immutable
sealed class ServiceEvent {}

final class BookServiceEvent extends ServiceEvent {
  final int serviceId;
  final int salonId;
  final String bookingTime;
  BookServiceEvent(
      {required this.serviceId,
      required this.salonId,
      required this.bookingTime});
}
