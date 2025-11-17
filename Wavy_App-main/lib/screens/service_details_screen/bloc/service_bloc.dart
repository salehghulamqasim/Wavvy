import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:wavy_app/network/api_network.dart';

part 'service_event.dart';
part 'service_state.dart';

class ServiceBloc extends Bloc<ServiceEvent, ServiceState> {
  ApiNetwork api = ApiNetwork();
  int serviceId = 1;

  ServiceBloc() : super(ServiceInitial()) {
    on<ServiceEvent>((event, emit) {});

    on<BookServiceEvent>((event, emit) async {
      emit(LoadingState());
      try {
        await api.bookingService(
            userId: 2,
            serviceId: event.serviceId,
            salonId: event.salonId,
            bookingTime: event.bookingTime,
            paymentMethod: 'cash');
        emit(SuccessState());
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });
  }
}
