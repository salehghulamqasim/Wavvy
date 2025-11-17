import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:wavy_app_admin/components/elevated_button_component/elevated_button_component.dart';
import 'package:wavy_app_admin/components/textFormField_component/text_form_field_component.dart';
import 'package:wavy_app_admin/screens/auth_screens/bloc/auth_bloc.dart';
import 'package:wavy_app_admin/screens/auth_screens/verification_screen.dart';

class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(),
      child: Builder(builder: (context) {
        final bloc = context.read<AuthBloc>();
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
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => VerificationScreen(
                            email: bloc.emailController.text,
                            userName: bloc.nameController.text,
                            password: bloc.passController.text,
                            confirmPassword: bloc.confirmPassController.text,
                            isRegistering: true,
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
            body: Form(
              key: bloc.formKey,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    spacing: 10,
                    children: [
                      const Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: EdgeInsets.all(30),
                          child: Text(
                            "تسجيل",
                            style: TextStyle(
                              fontSize: 35,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      CustomTextFormField(
                          hintText: 'الاسم',
                          controller: bloc.nameController),
                      CustomTextFormField(
                          hintText: 'الايميل',
                          controller: bloc.emailController),
                      BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, state) {
                          bool isPasswordVisible = bloc.isPasswordVisible;
                          if (state is PasswordVisibilityState) {
                            isPasswordVisible = state.isPasswordVisible;
                          }

                          return CustomTextFormField(
                              obscureText: !isPasswordVisible,
                              hintText: 'كلمة المرور',
                              prefixIcon: IconButton(
                                icon: Icon(isPasswordVisible
                                    ? Icons.visibility
                                    : Icons.visibility_off),
                                color: Colors.grey,
                                onPressed: () {
                                  bloc.add(PasswordVisibilityEvent());
                                },
                              ),
                              controller: bloc.passController);
                        },
                      ),
                      BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, state) {
                          bool isConfirmPassVisible = bloc.isConfirmPassVisible;
                          if (state is ConfirmPassVisibilityState) {
                            isConfirmPassVisible = state.isConfirmPassVisible;
                          }
                          return CustomTextFormField(
                              obscureText: !isConfirmPassVisible,
                              hintText: 'تأكيد كلمة المرور',
                              prefixIcon: IconButton(
                                icon: Icon(isConfirmPassVisible
                                    ? Icons.visibility
                                    : Icons.visibility_off),
                                color: Colors.grey,
                                onPressed: () {
                                  bloc.add(ConfirmPassVisibilityEvent());
                                },
                              ),
                              controller: bloc.confirmPassController);
                        },
                      ),
                      const SizedBox(
                        height: 165,
                      ),
                      CustomElevatedButton(
                        onPressed: () {
                          if (bloc.formKey.currentState!.validate()) {
                            bloc.add(RegisterEvent());
                          }
                        },
                        backgroundColor: const Color(0xff897AFB),
                        text: 'تسجيل',
                        textColor: Colors.white,
                        fontSize: 20,
                      )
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
