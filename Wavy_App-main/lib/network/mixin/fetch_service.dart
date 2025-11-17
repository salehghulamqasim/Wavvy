import 'package:dio/dio.dart';
import 'package:wavy_app/models/service_model.dart';
import 'package:wavy_app/network/constant_network.dart';

mixin FetchService on ConstantNetwork {
  Future<List<ServiceModel>> fetchService({required int salonId}) async {
    try {
      final response = await dio.get('$baseurl$fetchServiceEndPoint',
          queryParameters: {'salon_id': salonId},
          options: Options(responseType: ResponseType.json));

      if (response.statusCode == 200) {
        var serviceDetails =
            response.data['services']; // "services" field from the response

        // Ensure the serviceDetails is a list, and map it to a list of ServiceModel objects
        final List<ServiceModel> services = (serviceDetails as List)
            .map((serviceJson) => ServiceModel.fromJson(serviceJson))
            .toList();

        return services;
      } else {
        throw Exception('Failed to load service details');
      }
    } on DioException catch (e) {
      throw FormatException(e.response?.data['error']);
    } catch (e) {
      throw FormatException(e.toString());
    }
  }
}
