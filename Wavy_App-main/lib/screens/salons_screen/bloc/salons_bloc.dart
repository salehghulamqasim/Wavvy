import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:wavy_app/models/salon_model.dart';
import 'package:wavy_app/models/service_model.dart';
import 'package:wavy_app/network/api_network.dart';

part 'salons_event.dart';
part 'salons_state.dart';

class SalonsBloc extends Bloc<SalonsEvent, SalonsState> {
  ApiNetwork api = ApiNetwork();
  TextEditingController searchController = TextEditingController();
  List<SalonModel> salons = [];
  List<SalonModel> filteredSalons = [];
  List<ServiceModel> services = [];
  String serviceId = '1';
  SalonsBloc() : super(SalonsInitial()) {
    on<SalonsEvent>((event, emit) {});

    // Fetch salons
    on<FetchSalonsEvent>((event, emit) async {
      emit(LoadingState());
      try {
        salons = await api.fetchSalons();

        filteredSalons = List.from(salons);

        emit(SuccessState());
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });

    // Search salons
    on<SearchSalonEvent>((event, emit) async {
      emit(LoadingState());

      String searchTerm = event.query.trim();
      if (searchTerm.isEmpty) {
        emit(ErrorState(msg: "Search query cannot be empty"));
        return;
      }

      try {
        filteredSalons = salons.where((salon) {
          return salon.salonTitle
                  .toLowerCase()
                  .contains(searchTerm.toLowerCase()) ||
              salon.salonLocation
                  .toLowerCase()
                  .contains(searchTerm.toLowerCase()) ||
              salon.bestServiceTitle
                  .toLowerCase()
                  .contains(searchTerm.toLowerCase());
        }).toList();

        if (filteredSalons.isEmpty) {
          emit(ErrorState(msg: "No results found"));
        } else {
          emit(SuccessState());
        }
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });

    on<GetServiceEvent>((event, emit) async {
      emit(LoadingState());
      try {
        List<ServiceModel> services = (await api.fetchService(
            salonId: event.salonId));
        List<SalonModel> salons = await api.fetchSalons();

        emit(ServiceSuccessState(service: services, salon: salons));
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });
  }
}
