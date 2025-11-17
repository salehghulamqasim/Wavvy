import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:wavy_app/models/comment_model.dart';
import 'package:wavy_app/network/constant_network.dart';

mixin FetchComments on ConstantNetwork {
  Future<List<CommentsModel>> fetchComments() async {
    try {
      final response = await dio.get('$baseurl$fetchCommentsEndPoint',
          options: Options(responseType: ResponseType.json));
  

      if (response.data is Map<String, dynamic>) {
        var comments = response.data['comments'];
      

        if (comments is List) {
          List<CommentsModel> commentList = comments
              .map((comment) => CommentsModel.fromJson(comment))
              .toList();
          return commentList;
        } else {
          throw const FormatException(
              'The comments data is not in the expected List format');
        }
      } else {
        var decodedData = jsonDecode(response.data);
        var comments = decodedData['comments'];

        if (comments is List) {
          List<CommentsModel> commentList = comments
              .map((comment) => CommentsModel.fromJson(comment))
              .toList();
          return commentList;
        } else {
          throw const FormatException(
              'The comments data is not in the expected List format after decoding');
        }
      }
    } on DioException catch (e) {
      throw FormatException(e.response?.data['data']);
    } catch (e) {
      throw FormatException(e.toString());
    }
  }
}
