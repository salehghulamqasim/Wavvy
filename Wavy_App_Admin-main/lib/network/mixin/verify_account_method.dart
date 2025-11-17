import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:wavy_app_admin/network/constant_network.dart';

mixin VerifyAccountMethod on ConstantNetwork {
  Future<void> verifyAccount(
      {required String email,
      required String userName,
      required String password,
      required String otp}) async {
    try {
      final response = await dio.post(
        "$baseurl$verifyEndPoint",
        data: {
          "email": email,
          "username": userName,
          "password": password,
          "code": otp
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
    }
  }

  Future<void> loginVerify({required String email, required String otp}) async {
    try {
      final response = await dio.post(
        "$baseurl$loginVerifyEndPoint",
        data: {"email": email, "code": otp},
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
    }
  }
}
