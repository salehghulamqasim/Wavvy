import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:wavy_app/models/salon_model.dart';
import 'package:wavy_app/screens/salons_screen/bloc/salons_bloc.dart';
import 'package:wavy_app/screens/service_details_screen/service_details_screen.dart';

class SalonDetailsScreen extends StatelessWidget {
  const SalonDetailsScreen(
      {super.key,
      required this.salonId,
      required this.salons,
      required this.selectedSalonIndex});
  final int salonId;
  final List<SalonModel> salons;
  final int selectedSalonIndex;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SalonsBloc()..add(GetServiceEvent(salonId: salonId)),
      child: Builder(builder: (context) {
        final salon = salons[selectedSalonIndex];
        return BlocListener<SalonsBloc, SalonsState>(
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
            if (state is ServiceSuccessState) {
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
            appBar: AppBar(
              backgroundColor: Colors.white,
              automaticallyImplyLeading: true,
              foregroundColor: Colors.grey,
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Salon Details Section
                    SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Material(
                              color: Colors.white,
                              shadowColor: Colors.grey,
                              elevation: 1,
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                width: double.infinity,
                                height: 270,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border:
                                      Border.all(color: Colors.grey.shade300),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          salon.salonTitle,
                                          style: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 22,
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Container(
                                          width: 70,
                                          height: 70,
                                          decoration: BoxDecoration(
                                            color: Colors.grey[300],
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            child: Image.network(
                                              salon.salonImage,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 40),
                                    Center(
                                      child: Text(
                                        salon.salonDescription,
                                        textDirection: TextDirection.rtl,
                                        style: TextStyle(
                                            fontSize: 18,
                                            color: Colors.grey[600]),
                                      ),
                                    ),
                                    const Spacer(),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          salon.salonLocation,
                                          style: const TextStyle(
                                              fontSize: 16, color: Colors.grey),
                                          textAlign: TextAlign.left,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),

                    // Service Details Section (Show All Services)
                    BlocBuilder<SalonsBloc, SalonsState>(
                      builder: (context, state) {
                        if (state is LoadingState) {
                          return Center(
                              child: Lottie.asset(
                                  "assets/json/salon_loading.json"));
                        } else if (state is ServiceSuccessState) {
                          final services = state.service;

                          // Display all services using ListView
                          return SingleChildScrollView(
                            child: Column(
                              children: services.map<Widget>((service) {
                                return Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Material(
                                    color: Colors.white,
                                    shadowColor: Colors.grey,
                                    elevation: 1,
                                    borderRadius: BorderRadius.circular(10),
                                    child: InkWell(
                                      onTap: () {
                                        Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (context) {
                                          return ServiceDetailsScreen(
                                              services:
                                                  service); // Passing single service
                                        }));
                                      },
                                      child: Container(
                                        width: double.infinity,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20, vertical: 8),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                              color: Colors.grey.shade300),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  service.busy.toString() == '0'
                                                      ? 'متاح'
                                                      : "مشغول",
                                                  style: const TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.grey),
                                                ),
                                                Text(
                                                  service.serviceName,
                                                  style: TextStyle(
                                                      fontSize: 20,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.grey[600]),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 20),
                                            Text(
                                              service.description,
                                              style: const TextStyle(
                                                  fontSize: 16,
                                                  color: Colors.grey),
                                              textAlign: TextAlign.end,
                                            ),
                                            const SizedBox(height: 30),
                                            Row(
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                      service.servicePrice,
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        color: Colors
                                                            .orange.shade700,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(
                                                  width: 50,
                                                ),
                                                Row(
                                                  children:
                                                      List.generate(5, (index) {
                                                    return Icon(
                                                      index <
                                                              double.parse(
                                                                  service
                                                                      .rating)
                                                          ? Icons.star
                                                          : Icons.star_border,
                                                      color: Colors.black87,
                                                      size: 14,
                                                    );
                                                  }),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(), // Render a list of all services
                            ),
                          );
                        } else if (state is ErrorState) {
                          return const SizedBox.shrink();
                        } else {
                          return const Center(child: Text('No data available'));
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
