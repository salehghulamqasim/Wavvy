import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:wavy_app/network/constant_network.dart';

mixin RegisterMethod on ConstantNetwork {
  Future<void> register(
      {required String email,
      required String userName,
      required String password,
      required String confirmPassword}) async {
    try {
      final response = await dio.post(
        "$baseurl$registerEndPoint",
        data: {
          "email": email,
          "username": userName,
          "password": password,
          "confirm_password": confirmPassword
        },
        options: Options(
          headers: {'Content-Type': 'application/x-www-form-urlencoded'},
          validateStatus: (status) {
            return status! < 500; 
          },
        ),
      );
      if (response.data is String) {
        response.data = jsonDecode(response.data); 
      }

      if (response.data is Map) {
        var status =
            response.data['status']; 
        if (status == 'success') {
          return response.data;
        } else if (status == 'error') {
          throw FormatException("${response.data['message']}");
        } else {
          throw FormatException('Unexpected status: $status');
        }
      } else {
        throw FormatException(
            'Unexpected response format: ${response.data.runtimeType}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw FormatException(
            e.response?.data['message'] ?? 'Dio error occurred');
      } else {
        throw FormatException('Dio error occurred: ${e.message}');
      }
    } catch (e) {
      rethrow;
      //throw FormatException("unknown error $e");
    }
  }
}
