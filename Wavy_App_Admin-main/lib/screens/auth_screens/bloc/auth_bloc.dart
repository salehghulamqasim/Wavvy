import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:wavy_app_admin/data_layer/auth_data_layer.dart';
import 'package:wavy_app_admin/network/api_network.dart';
import 'package:wavy_app_admin/setup/setup.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final formKey = GlobalKey<FormState>();
  ApiNetwork api = ApiNetwork();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();
  TextEditingController otpController = TextEditingController();
  final authData = getIt.get<AuthDataLayer>();
  bool isPasswordVisible = false;
  bool isConfirmPassVisible = false;
  AuthBloc() : super(AuthInitial()) {
    on<AuthEvent>((event, emit) {});

    on<OnKeyboardTapEvent>((event, emit) {
      if (event.pin.length < 4) {
        emit(PinState(pin: event.pin + event.value));
      }
    });

    on<OnBackspaceEvent>((event, emit) {
      if (event.pin.isNotEmpty) {
        emit(PinState(pin: event.pin.substring(0, event.pin.length - 1)));
      }
    });

    on<OnClearEvent>((event, emit) {
      if (event.pin.isNotEmpty) {
        emit(PinState(pin: ''));
      }
    });

    on<RegisterEvent>((event, emit) async {
      emit(LoadingState());
      try {
        await api.register(
            email: emailController.text,
            userName: nameController.text,
            password: passController.text,
            confirmPassword: confirmPassController.text);
        emit(SuccessState());
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });

    on<VerifyEvent>((event, emit) async {
      String userName = event.userName ?? '';
      String password = event.password ?? '';
      emit(LoadingState());
      try {
        await api.verifyAccount(
            email: event.email,
            userName: userName,
            password: password,
            otp: event.otp);
        authData.email = event.email;
        authData.box.write('email', event.email);
        authData.userName = event.userName;
        authData.box.write('userName', event.userName);
        authData.password = event.password;
        authData.box.write('password', event.password);

        emit(SuccessState());
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });

    on<LoginEvent>((event, emit) async {
      emit(LoadingState());
      try {
        await api.loginMethod(
          email: authData.email!,
          password: authData.password!,
        );
        emit(SuccessState());
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });

    on<LoginVerifyEvent>((event, emit) async {
      emit(LoadingState());
      try {
        await api.loginVerify(email: event.email, otp: event.otp);
        authData.email = event.email;
        authData.box.write('email', event.email);

        emit(SuccessState());
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });

    on<PasswordVisibilityEvent>((event, emit) async {
      isPasswordVisible = !isPasswordVisible;
      emit(PasswordVisibilityState(isPasswordVisible));
    });

    on<ConfirmPassVisibilityEvent>((event, emit) async {
      isConfirmPassVisible = !isConfirmPassVisible;
      emit(ConfirmPassVisibilityState(isConfirmPassVisible));
    });
  }
}
