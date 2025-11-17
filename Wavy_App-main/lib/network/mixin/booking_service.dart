import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:wavy_app/network/constant_network.dart';

mixin BookingService on ConstantNetwork {
  Future<void> bookingService(
      {required int userId,
      required int serviceId,
      required int salonId,
      required String bookingTime,
      required String paymentMethod,
      }) async {
    try {
      final response = await dio.post(
        "$baseurl$bookingEndPoint",
        data: {
          "user_id": userId,
          "service_id": serviceId,
          "salon_id": salonId,
          "booking_time": bookingTime,
          "payment_method": paymentMethod
        },
        options: Options(
          headers: {'Content-Type': 'application/json'},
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
