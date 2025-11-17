import 'package:dio/dio.dart';
import 'package:wavy_app_admin/network/constant_network.dart';

mixin LoginMethod on ConstantNetwork {
  loginMethod({required String email, required String password}) async {
    try {
       await dio.post(
        baseurl + loginEndPoint,
        data: {"email": email, "password_hash": password},
        options: Options(
          headers: {'Content-Type': 'application/x-www-form-urlencoded'},
          validateStatus: (status) {
            return status! < 500; 
          },
        ),
      );
    } on DioException catch (e) {
      throw FormatException(e.response!.data['data'].toString());
    } catch (e) {
      throw FormatException(e.toString());
    }
  }
}
