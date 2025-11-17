import 'package:dio/dio.dart';
import 'package:wavy_app/models/salon_model.dart';
import 'package:wavy_app/network/constant_network.dart';

mixin SearchSalons on ConstantNetwork {
  Future<dynamic> searchSalons({required String searchQuery}) async {
    try {
      final response = await dio.get(
        baseurl + searchSalonsEndPoint,
        queryParameters: {'query': searchQuery},
        options: Options(
          validateStatus: (status) {
            return status! < 500;
          },
        ),
      );

      var decodedData = response.data;

      if (decodedData['status'] == 'error') {
        String errorMessage = decodedData['message'] ?? 'Unknown error';
        throw FormatException(errorMessage);
      }

      var salons = decodedData['salons'];

      if (salons == null) {
        throw const FormatException('The salon field is null.');
      } else if (salons is List) {
        List<SalonModel> salonsList =
            salons.map((salon) => SalonModel.fromJson(salon)).toList();
        return salonsList;
      } else {
        throw const FormatException(
            'The data is not in the expected List format after decoding');
      }
    } on DioException catch (e) {
      if (e.response != null && e.response!.data != null) {
        var errorData = e.response!.data;
        String errorMessage = errorData['message'] ?? 'Unknown error';
        throw FormatException(errorMessage);
      }
    } catch (e) {

      rethrow;
      //throw FormatException(e.toString());
    }
  }
}
