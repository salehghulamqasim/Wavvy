import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:wavy_app_admin/components/elevated_button_component/elevated_button_component.dart';
import 'package:wavy_app_admin/data_layer/auth_data_layer.dart';
import 'package:wavy_app_admin/screens/auth_screens/bloc/auth_bloc.dart';
import 'package:wavy_app_admin/screens/auth_screens/verification_screen.dart';
import 'package:wavy_app_admin/setup/setup.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(),
      child: Builder(builder: (context) {
        final bloc = context.read<AuthBloc>();
        final authData = getIt.get<AuthDataLayer>();
        return BlocListener<AuthBloc, AuthState>(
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
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100)),
                  content: Text(
                    'Verification code was sent to your email!',
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                  backgroundColor: Color(0xff25B6DC),
                  duration: Duration(seconds: 2),
                ),
              );
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => VerificationScreen(
                            email: authData.email ?? '',
                            userName: authData.userName ?? '',
                            password: authData.password ?? '',
                            confirmPassword: '',
                            isRegistering: false,
                          )));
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
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      for (int i = 1; i <= 3; i++)
                        Container(
                          width: 180 + (i * 30),
                          height: 180 + (i * 30),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withAlpha(5 * i),
                              boxShadow: [
                                BoxShadow(
                                    color:
                                        const Color.fromARGB(255, 187, 182, 182)
                                            .withAlpha(30),
                                    offset: const Offset(0, 4),
                                    blurStyle: BlurStyle.outer,
                                    spreadRadius: 2)
                              ]),
                        ),
                      const CircleAvatar(
                        radius: 75,
                        backgroundColor: Color(0xff897AFB),
                        child: CircleAvatar(
                          radius: 55,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 45,
                            backgroundImage:
                                AssetImage('assets/png/onboarding_img.png'),
                          ),
                        ),
                      ),
                      const Positioned(
                        top: 5,
                        left: 5,
                        child: CircleAvatar(
                          radius: 22,
                          backgroundColor: Color(0xff897AFB),
                          child: CircleAvatar(
                            radius: 20,
                            backgroundImage:
                                AssetImage('assets/png/onboarding_img2.png'),
                          ),
                        ),
                      ),
                      const Positioned(
                        top: 0,
                        right: 30,
                        child: CircleAvatar(
                          radius: 15,
                          backgroundColor: Color(0xff897AFB),
                          child: Icon(
                            Icons.location_on_outlined,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          radius: 22,
                          backgroundColor: Color(0xff897AFB),
                          child: CircleAvatar(
                            radius: 20,
                            backgroundImage:
                                AssetImage('assets/png/profile_img.png'),
                          ),
                        ),
                      ),
                      const Positioned(
                        bottom: 0,
                        left: 30,
                        child: CircleAvatar(
                          radius: 15,
                          backgroundColor: Color(0xff897AFB),
                          child: Icon(
                            size: 15,
                            Icons.favorite_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 100),
                  const Text(
                    'ابحثي واحجزي\nصالونك الآن',
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'استمتعي بقاعدة كبيرة من الصالونات للعناية\n بجمالك واحجزي متى ما اردتي ',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color.fromARGB(255, 171, 171, 171),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 50),
                  CustomElevatedButton(
                    onPressed: () {
                      if (authData.email == null || authData.password == null) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const VerificationScreen(
                                      email: '',
                                      userName: '',
                                      password: '',
                                      confirmPassword: '',
                                      isRegistering: false,
                                    )));
                      } else {
                        bloc.add(LoginEvent());
                      }
                    },
                    backgroundColor: const Color(0xff897AFB),
                    text: 'ابدئي الان',
                    textColor: Colors.white,
                    fontSize: 20,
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
