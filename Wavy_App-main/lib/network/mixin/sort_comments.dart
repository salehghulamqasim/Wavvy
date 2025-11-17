import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:wavy_app/models/comment_model.dart';
import 'package:wavy_app/network/constant_network.dart';

mixin SortComments on ConstantNetwork {
  Future<dynamic> sortByNewestComment() async {
    try {
      final response =
          await dio.get('$baseurl${sortCommentsEndPoint}created_at');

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
      if (e.response != null && e.response!.data != null) {
        var errorData = e.response!.data;
        String errorMessage = errorData['message'] ?? 'Unknown error';
        throw FormatException(errorMessage);
      }
    } catch (e) {
      throw FormatException(e.toString());
    }
  }

  Future<dynamic> sortByNewestCommentDesc() async {
    try {
      final response =
          await dio.get('$baseurl${sortCommentsEndPoint}created_at&order=DESC');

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
      if (e.response != null && e.response!.data != null) {
        var errorData = e.response!.data;
        String errorMessage = errorData['message'] ?? 'Unknown error';
        throw FormatException(errorMessage);
      }
    } catch (e) {
      throw FormatException(e.toString());
    }
  }

  Future<dynamic> sortByNewestCommentAsc() async {
    try {
      final response =
          await dio.get('$baseurl${sortCommentsEndPoint}created_at&order=ASC');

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
      if (e.response != null && e.response!.data != null) {
        var errorData = e.response!.data;
        String errorMessage = errorData['message'] ?? 'Unknown error';

        throw FormatException(errorMessage);
      }
    } catch (e) {
      throw FormatException(e.toString());
    }
  }

  Future<dynamic> sortByLikedComment() async {
    try {
      final response =
          await dio.get('$baseurl${sortCommentsEndPoint}likes_count');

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
      if (e.response != null && e.response!.data != null) {
        var errorData = e.response!.data;
        String errorMessage = errorData['message'] ?? 'Unknown error';

        throw FormatException(errorMessage);
      }
    } catch (e) {
      throw FormatException(e.toString());
    }
  }

  Future<dynamic> sortByLikedCommentDesc() async {
    try {
      final response = await dio
          .get('$baseurl${sortCommentsEndPoint}likes_count&order=DESC');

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
      if (e.response != null && e.response!.data != null) {
        var errorData = e.response!.data;
        String errorMessage = errorData['message'] ?? 'Unknown error';

        throw FormatException(errorMessage);
      }
    } catch (e) {
      throw FormatException(e.toString());
    }
  }

  Future<dynamic> sortByLikedCommentAsc() async {
    try {
      final response =
          await dio.get('$baseurl${sortCommentsEndPoint}likes_count&order=ASC');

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
      if (e.response != null && e.response!.data != null) {
        var errorData = e.response!.data;
        String errorMessage = errorData['message'] ?? 'Unknown error';

        throw FormatException(errorMessage);
      }
    } catch (e) {
      throw FormatException(e.toString());
    }
  }
}
