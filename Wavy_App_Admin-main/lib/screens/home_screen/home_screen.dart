import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:wavy_app_admin/components/container_component/salons_container_component.dart';
import 'package:wavy_app_admin/components/textField_component/search_text_field_component.dart';
import 'package:wavy_app_admin/data_layer/auth_data_layer.dart';
import 'package:wavy_app_admin/screens/home_screen/bloc/booking_bloc.dart';
import 'package:wavy_app_admin/setup/setup.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> salonTitles = [
      'يارا خالد',
      'شوق محمد',
      'مريم فهد',
      'يارا خالد',
      'شوق محمد',
      'مريم فهد',
      'يارا خالد',
    ];
    final List<String> img = [
      'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?q=80&w=3000&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'https://images.unsplash.com/photo-1604681630513-69474a4e253f?q=80&w=3027&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'https://images.unsplash.com/photo-1590926938512-c0d7e5c39abd?q=80&w=3125&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?q=80&w=3000&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'https://images.unsplash.com/photo-1604681630513-69474a4e253f?q=80&w=3027&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'https://images.unsplash.com/photo-1590926938512-c0d7e5c39abd?q=80&w=3125&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'https://images.unsplash.com/photo-1590926938512-c0d7e5c39abd?q=80&w=3125&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    ];
    return BlocProvider(
      create: (context) => BookingBloc()..add(FetchBookingEvent()),
      child: Builder(builder: (context) {
        final bloc = context.read<BookingBloc>();
        return BlocListener<BookingBloc, BookingState>(
          listener: (context, state) {
            if (state is LoadingState) {
              showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                        backgroundColor: Colors.transparent,
                        content: Lottie.asset("assets/json/salon_loading.json"),
                      ));
            }
            if (state is SuccessState) {
              Navigator.pop(context);
            }
            if (state is ErrorState) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100)),
                    backgroundColor: const Color(0xffBF60EE),
                    content: Text(
                      state.msg,
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    )),
              );
            }
          },
          child: Scaffold(
            backgroundColor: Colors.white,
            body: Padding(
              padding: const EdgeInsets.only(top: 80, right: 30, left: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Search Bar
                            SizedBox(
                              height: 40,
                              child: Material(
                                color: Colors.white,
                                shadowColor:
                                    const Color.fromARGB(255, 232, 231, 231),
                                elevation: 1,
                                borderRadius: BorderRadius.circular(50),
                                child: CustomSearchBar(
                                  controller: TextEditingController(),
                                  onSubmitted: (value) {},
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: const BoxDecoration(
                            color: Color(0xff897AFB),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(0, 2),
                                blurRadius: 1,
                                color: Color.fromARGB(255, 158, 149, 224),
                              )
                            ],
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.grid_view_outlined,
                                color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: BlocBuilder<BookingBloc, BookingState>(
                      builder: (context, state) {
                        if (state is LoadingState) {
                          return Center(
                              child: Lottie.asset(
                                  "assets/json/salon_loading.json"));
                        } else if (state is SuccessState) {
                          final services = bloc.filteredBookService;
                          if (services.isEmpty) {
                            return const Center(
                                child: Text('No results found.'));
                          }
                          return ListView.builder(
                            itemCount: services.length,
                            itemBuilder: (context, index) {
                              final service = services[index];
                              return CustomSalonContainer(
                                distance: () {
                                  DateTime bookingTime =
                                      DateTime.parse(service.bookingTime);
                                  DateTime now = DateTime.now();
                                  Duration difference =
                                      now.difference(bookingTime);

                                  if (difference.inMinutes < 1) {
                                    return 'منذ لحظات';
                                  } else if (difference.inMinutes < 60) {
                                    return 'منذ ${difference.inMinutes} دقائق';
                                  } else if (difference.inHours < 24) {
                                    return 'منذ ${difference.inHours} ساعات';
                                  } else if (difference.inDays < 7) {
                                    return 'منذ ${difference.inDays} أيام';
                                  } else {
                                    return 'منذ ${difference.inDays ~/ 7} أسابيع';
                                  }
                                }(),
                                title: salonTitles[index],
                                subTitle: service.paymentMethod == 'cash'
                                    ? 'لم تكمل عملية الدفع'
                                    : 'تم الدفع  ',
                                onTap: () {},
                                img: img[index],
                              );
                            },
                          );
                        } else if (state is ErrorState) {
                          return const SizedBox.shrink();
                        } else {
                          return const Center(child: Text('No data available'));
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
