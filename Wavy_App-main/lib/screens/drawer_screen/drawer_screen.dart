import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wavy_app/components/elevated_button_component/elevated_button_component.dart';
import 'package:wavy_app/components/list_tile_component/drawer_list_tile_componenet.dart';
import 'package:wavy_app/data_layer/auth_data_layer.dart';
import 'package:wavy_app/screens/drawer_screen/bloc/drawer_bloc.dart';
import 'package:wavy_app/screens/onboarding_screen/onboarding_screen.dart';
import 'package:wavy_app/screens/salons_screen/salons_screen.dart';
import 'package:wavy_app/setup/setup.dart';

class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DrawerBloc(),
      child: Builder(builder: (context) {
        final bloc = context.read<DrawerBloc>();
        final authData = getIt.get<AuthDataLayer>();
        return Padding(
          padding: const EdgeInsets.only(top: 110),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              ListTile(
                title: Text(
                  '${authData.userName}',
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      color: Colors.white),
                  textAlign: TextAlign.right,
                ),
                subtitle: Text(
                  'عميلة جديدة',
                  style: TextStyle(
                      color: Colors.white.withOpacity(0.5), fontSize: 16),
                  textAlign: TextAlign.right,
                ),
                trailing: Container(
                  width: 40,
                  height: 40,
                  decoration:
                      const BoxDecoration(shape: BoxShape.circle, boxShadow: [
                    BoxShadow(
                        offset: Offset(0, 3),
                        blurRadius: 4,
                        color: Color.fromARGB(255, 115, 114, 114))
                  ]),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/png/profile_img.png',
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              BlocBuilder<DrawerBloc, DrawerState>(
                builder: (context, state) {
                  int selectedIndex = -1;
                  if (state is SelectedIndexState) {
                    selectedIndex = state.index;
                  }
                  return Column(
                    children: [
                      CustomDrawerListTile(
                        title: 'المشاغل',
                        onTap: () {
                          bloc.add(SelectedIndexEvent(index: 0));
                          Navigator.of(context)
                              .push(MaterialPageRoute(builder: (context) {
                            return const SalonsScreen();
                          }));
                        },
                        color: selectedIndex == 0
                            ? const Color(0xffA195FB)
                            : const Color(0xff897AFB),
                      ),
                      CustomDrawerListTile(
                        title: 'المفضلة',
                        onTap: () {
                          bloc.add(SelectedIndexEvent(index: 1));
                        },
                        color: selectedIndex == 1
                            ? const Color(0xffA195FB)
                            : const Color(0xff897AFB),
                      ),
                      CustomDrawerListTile(
                        title: 'الرسائل',
                        onTap: () {
                          bloc.add(SelectedIndexEvent(index: 2));
                        },
                        color: selectedIndex == 2
                            ? const Color(0xffA195FB)
                            : const Color(0xff897AFB),
                      ),
                      CustomDrawerListTile(
                        title: 'الطلبات',
                        onTap: () {
                          bloc.add(SelectedIndexEvent(index: 3));
                        },
                        color: selectedIndex == 3
                            ? const Color(0xffA195FB)
                            : const Color(0xff897AFB),
                      ),
                      CustomDrawerListTile(
                        title: 'ملفي',
                        onTap: () {
                          bloc.add(SelectedIndexEvent(index: 4));
                        },
                        color: selectedIndex == 4
                            ? const Color(0xffA195FB)
                            : const Color(0xff897AFB),
                      ),
                    ],
                  );
                },
              ),
              const Spacer(),
              ListTile(
                onTap: () {},
                trailing: const Icon(
                  Icons.settings,
                  color: Colors.white,
                ),
                title: const Text(
                  'الإعدادات',
                  textAlign: TextAlign.right,
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
              const Spacer(),
              Expanded(
                child: Align(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: CustomElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                            MaterialPageRoute(builder: (context) {
                          return const OnboardingScreen();
                        }));
                      },
                      backgroundColor: Colors.white,
                      text: "تسجيل الخروج",
                      textColor: const Color(0xffAC5254),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
