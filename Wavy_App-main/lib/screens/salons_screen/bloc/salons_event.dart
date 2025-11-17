part of 'salons_bloc.dart';

@immutable
sealed class SalonsEvent {}


final class FetchSalonsEvent extends SalonsEvent {}

final class SearchSalonEvent extends SalonsEvent {
  final String query;
  SearchSalonEvent({required this.query});
}


final class GetServiceEvent extends SalonsEvent {
  final int salonId;
  GetServiceEvent({required this.salonId});
}