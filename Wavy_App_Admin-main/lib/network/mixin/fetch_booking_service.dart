import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:wavy_app_admin/models/book_service_model.dart';
import 'package:wavy_app_admin/network/constant_network.dart';

mixin FetchBookingService on ConstantNetwork {
  Future<List<BookServiceModel>> fetchBookingService() async {
    try {
      final response = await dio.get('$baseurl$getSalonBookingsEndPoint',
          options: Options(responseType: ResponseType.json));

      var responseData = response.data;

      if (responseData is String) {
        responseData = jsonDecode(responseData);
      }

      if (responseData is List) {

        List<BookServiceModel> bookingList = responseData
            .map((booking) => BookServiceModel.fromJson(booking))
            .toList();

        return bookingList;
      } else {
        throw const FormatException(
            'The response data is not in the expected List format');
      }
    } on DioException catch (e) {
      throw FormatException(e.response?.data['salons']);
    } catch (e) {
      throw FormatException(e.toString());
    }
  }
}
