import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:wavy_app/models/comment_model.dart';
import 'package:wavy_app/network/constant_network.dart';

mixin SearchComment on ConstantNetwork {
  Future<dynamic> searchComment({required String searchTerm}) async {
    try {
      final response = await dio.get(baseurl + searchCommentsEndPoint,
          queryParameters: {"search_term": searchTerm});
      var decodedData = jsonDecode(response.data);

      if (decodedData['status'] == 'error') {
        String errorMessage = decodedData['message'] ?? 'Unknown error';
        throw FormatException(errorMessage);
      }

      var comments = decodedData['comments'];

      if (comments == null) {
        throw const FormatException('The comments field is null.');
      } else if (comments is List) {
        List<CommentsModel> commentList =
            comments.map((comment) => CommentsModel.fromJson(comment)).toList();
        return commentList;
      } else {
        throw const FormatException(
            'The comments data is not in the expected List format after decoding');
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
