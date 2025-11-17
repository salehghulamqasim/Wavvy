import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:wavy_app/models/comment_model.dart';
import 'package:wavy_app/network/api_network.dart';

part 'community_event.dart';
part 'community_state.dart';

class CommunityBloc extends Bloc<CommunityEvent, CommunityState> {
  ApiNetwork api = ApiNetwork();
  TextEditingController searchController = TextEditingController();

  List<CommentsModel> allComments = [];
  List<CommentsModel> filteredComments = [];

  CommunityBloc() : super(CommunityInitial()) {
    on<CommunityEvent>((event, emit) {});

    on<FetchCommentEvent>((event, emit) async {
      emit(LoadingState());
      try {
        allComments = await api.fetchComments();

        filteredComments = allComments;

        emit(SuccessState());
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });

    on<SearchCommentEvent>((event, emit) async {
      emit(LoadingState());
      try {
        String searchTerm = searchController.text;
        filteredComments = await api.searchComment(searchTerm: searchTerm);
        emit(SuccessState());
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });

    on<SortByNewestCommentEvent>((event, emit) async {
      emit(LoadingState());
      try {
        filteredComments = await api.sortByNewestComment();
        emit(SuccessState());
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });

    on<SortByLikedCommentEvent>((event, emit) async {
      emit(LoadingState());
      try {
        filteredComments = await api.sortByLikedComment();
        emit(SuccessState());
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });

    on<SortByLikedCommentDescEvent>((event, emit) async {
      emit(LoadingState());
      try {
        filteredComments = await api.sortByLikedCommentDesc();
        emit(SuccessState());
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });

    on<SortByLikedCommentAscEvent>((event, emit) async {
      emit(LoadingState());
      try {
        filteredComments = await api.sortByLikedCommentAsc();
        emit(SuccessState());
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });

    on<SortByNewestCommentDescEvent>((event, emit) async {
      emit(LoadingState());
      try {
        filteredComments = await api.sortByNewestCommentDesc();
        emit(SuccessState());
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });

    on<SortByNewestCommentAscEvent>((event, emit) async {
      emit(LoadingState());
      try {
        filteredComments = await api.sortByNewestCommentAsc();
        emit(SuccessState());
      } on FormatException catch (e) {
        emit(ErrorState(msg: e.message));
      } catch (e) {
        emit(ErrorState(msg: e.toString()));
      }
    });
  }
}
