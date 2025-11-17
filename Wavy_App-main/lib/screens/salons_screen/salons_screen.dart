import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:wavy_app/components/container_component/salons_container_component.dart';
import 'package:wavy_app/components/textField_component/search_text_field_component.dart';
import 'package:wavy_app/screens/drawer_screen/drawer_screen.dart';
import 'package:wavy_app/screens/salon_details_screen/salon_details_screen.dart';
import 'package:wavy_app/screens/salons_screen/bloc/salons_bloc.dart';

class SalonsScreen extends StatelessWidget {
  const SalonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final advancedDrawerController = AdvancedDrawerController();
    void handleMenuButtonPressed() {
      advancedDrawerController.showDrawer();
    }

    final List<String> distance = [
      '40 كم',
      '15 كم',
      '40 كم',
      '15 كم',
      '40 كم',
      '15 كم',
    ];
    final List<String> bestServiceTitle = [
      'عناية بالشعر',
      'مكياج وتساريح',
      'مساج',
      'عناية بالشعر',
      'مكياج وتساريح',
      'مساج',
    ];
    return BlocProvider(
      create: (context) => SalonsBloc()..add(FetchSalonsEvent()),
      child: Builder(builder: (context) {
        final bloc = context.read<SalonsBloc>();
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
          child: AdvancedDrawer(
            backdrop: Container(
                width: double.infinity,
                height: double.infinity,
                color: const Color(0xff897AFB),
                child: const DrawerScreen()),
            controller: advancedDrawerController,
            animationCurve: Curves.easeInOut,
            animationDuration: const Duration(milliseconds: 300),
            animateChildDecoration: true,
            rtlOpening: true,
            openScale: 0.75,
            openRatio: 0.65,
            disabledGestures: true,
            childDecoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(30)),
            ),
            drawer: const SizedBox.shrink(),
            child: Scaffold(
              backgroundColor: Colors.white,
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.grey,
                          )),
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
                                    shadowColor: const Color.fromARGB(
                                        255, 232, 231, 231),
                                    elevation: 1,
                                    borderRadius: BorderRadius.circular(50),
                                    child: CustomSearchBar(
                                      controller: bloc.searchController,
                                      onSubmitted: (value) {
                                        bloc.add(
                                            SearchSalonEvent(query: value));
                                      },
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 5),
                              ],
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16.0),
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
                                onPressed: () {
                                  handleMenuButtonPressed();
                                },
                                icon: const Icon(Icons.grid_view_outlined,
                                    color: Colors.white),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: BlocBuilder<SalonsBloc, SalonsState>(
                          builder: (context, state) {
                            if (state is LoadingState) {
                              return Center(
                                  child: Lottie.asset(
                                      "assets/json/salon_loading.json"));
                            } else if (state is SuccessState) {
                              final salons = bloc.filteredSalons;
                              if (salons.isEmpty) {
                                return const Center(
                                    child: Text('No results found.'));
                              }
                              return ListView.builder(
                                itemCount: salons.length,
                                itemBuilder: (context, index) {
                                  final salon = salons[index];
                                  return CustomSalonContainer(
                                    distance: distance[index],
                                    title: salon.salonTitle,
                                    subTitle: bestServiceTitle[index],
                                    img: salon.salonImage,
                                    onTap: () {
                                      final salonId = salon.salonId;
                                      final numericId = salonId.replaceAll(
                                          RegExp(r'[^0-9]'), '');

                                      Navigator.of(context).push(
                                          MaterialPageRoute(builder: (context) {
                                        return SalonDetailsScreen(
                                          salonId: int.parse(numericId),
                                          salons: salons,
                                          selectedSalonIndex: index,
                                        );
                                      }));
                                    },
                                  );
                                },
                              );
                            } else if (state is ErrorState) {
                              return const SizedBox.shrink();
                            } else {
                              return const Center(
                                  child: Text('No data available'));
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
