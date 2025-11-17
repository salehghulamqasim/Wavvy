import 'package:get_storage/get_storage.dart';

class AuthDataLayer {
  AuthDataLayer() {
    //box.erase();
    loadData();
  }
  final box = GetStorage();
  String? email;
  String? userName;
  String? password;

  loadData() {
    if (box.hasData("email")) {
      email = box.read('email');
    }
    if (box.hasData("password")) {
      password = box.read('password');
    }
    if (box.hasData("userName")) {
      userName = box.read('userName');
    }
  }
}
