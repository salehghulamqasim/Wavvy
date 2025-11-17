import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:onscreen_num_keyboard/onscreen_num_keyboard.dart';
import 'package:wavy_app/components/elevated_button_component/elevated_button_component.dart';
import 'package:wavy_app/screens/auth_screens/bloc/auth_bloc.dart';
import 'package:wavy_app/screens/auth_screens/create_account_screen.dart';
import 'package:wavy_app/screens/home_screen/home_screen.dart';

class VerificationScreen extends StatelessWidget {
  const VerificationScreen(
      {super.key,
      required this.email,
      required this.userName,
      required this.password,
      required this.confirmPassword,
      required this.isRegistering});
  final String email;
  final String userName;
  final String password;
  final String confirmPassword;
  final bool isRegistering;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(),
      child: Builder(builder: (context) {
        final bloc = context.read<AuthBloc>();
        String pin = '';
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
              if (isRegistering) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100)),
                    content: const Text(
                      'User registered successfully',
                      style: TextStyle(color: Colors.black),
                    ),
                    backgroundColor: const Color(0xff25B6DC),
                    duration: const Duration(seconds: 2),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100)),
                    content: const Text(
                      'user successfully logged in',
                      style: TextStyle(color: Colors.black),
                    ),
                    backgroundColor: const Color(0xff25B6DC),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()));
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
                      style: const TextStyle(color: Colors.white),
                    )),
              );
            }
          },
          child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: Colors.white,
              actions: <Widget>[
                IconButton(
                  icon: const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.grey,
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
            body: Column(
              children: [
                const Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: Text(
                      "تأكيد \nالحساب",
                      style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    if (state is PinState) {
                      pin = state.pin;
                    }
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(4, (index) {
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 17),
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: index < pin.length
                                ? const Color(0xff897AFB)
                                : Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(40),
                                blurRadius: 4,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              index < pin.length ? pin[index] : '',
                              style: const TextStyle(
                                fontSize: 24,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        );
                      }),
                    );
                  },
                ),

                const SizedBox(height: 30),

                // Keypad
                NumericKeyboard(
                  onKeyboardTap: (value) {
                    bloc.add(OnKeyboardTapEvent(value: value, pin));
                  },
                  textStyle: const TextStyle(
                    fontSize: 30.0,
                    color: Colors.black,
                  ),
                  rightButtonFn: () {
                    bloc.add(OnBackspaceEvent(pin));
                  },
                  rightButtonLongPressFn: () {
                    bloc.add(OnClearEvent(pin));
                  },
                  rightIcon: const Icon(Icons.close, color: Colors.grey),
                ),
                const SizedBox(height: 40),
                // Button
                CustomElevatedButton(
                  onPressed: () {
                    if (isRegistering) {
                      bloc.add(VerifyEvent(
                          email: email,
                          otp: pin,
                          userName: userName,
                          password: password));
                    } else {
                      bloc.add(LoginVerifyEvent(email: email, otp: pin));
                    }
                  },
                  backgroundColor: const Color(0xff897AFB),
                  text: 'تأكيد',
                  textColor: Colors.white,
                  fontSize: 20,
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                              builder: (context) =>
                                  const CreateAccountScreen()),
                        );
                      },
                      child: const Text(
                        "تسجيل",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    const Text(
                      'ليس لديك حساب؟ ',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}
