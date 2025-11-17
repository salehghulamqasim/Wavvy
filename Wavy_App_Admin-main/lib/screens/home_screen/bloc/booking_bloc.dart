import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:wavy_app_admin/models/book_service_model.dart';
import 'package:wavy_app_admin/network/api_network.dart';

part 'booking_event.dart';
part 'booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  ApiNetwork api = ApiNetwork();

  List<BookServiceModel> bookService = [];
  List<BookServiceModel> filteredBookService = [];

  BookingBloc() : super(BookingInitial()) {
    on<BookingEvent>((event, emit) {});

    on<FetchBookingEvent>((event, emit) async {
      emit(LoadingState());
      try {
        bookService = await api.fetchBookingService();

        filteredBookService = List.from(bookService);

        emit(SuccessState());
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });
  }
}
