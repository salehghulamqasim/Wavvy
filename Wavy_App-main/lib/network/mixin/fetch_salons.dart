import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:wavy_app/models/salon_model.dart';
import 'package:wavy_app/network/constant_network.dart';

mixin FetchSalons on ConstantNetwork {
  Future<List<SalonModel>> fetchSalons() async {
    try {
      final response = await dio.get('$baseurl$getSalonsEndPoint',
          options: Options(responseType: ResponseType.json));
      var responseData = response.data;

      if (responseData is String) {
        responseData = jsonDecode(responseData);
      }

      if (responseData is Map<String, dynamic>) {
        var salons = responseData['salons'];

        if (salons is List) {
          List<SalonModel> salonList =
              salons.map((comment) => SalonModel.fromJson(comment)).toList();
          return salonList;
        } else {
          throw const FormatException(
              'The data is not in the expected List format');
        }
      } else {
        throw const FormatException(
            'The response data is not in the expected Map format');
      }
    } on DioException catch (e) {
      throw FormatException(e.response?.data['salons']);
    } catch (e) {
      throw FormatException(e.toString());
    }
  }
}
