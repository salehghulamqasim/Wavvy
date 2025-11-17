part of 'community_bloc.dart';

@immutable
sealed class CommunityEvent {}

final class FetchCommentEvent extends CommunityEvent {}

final class SearchCommentEvent extends CommunityEvent {
  final String term;
  SearchCommentEvent({required this.term});
}

final class SortByNewestCommentEvent extends CommunityEvent {}

final class SortByLikedCommentEvent extends CommunityEvent {}

final class SortByNewestCommentDescEvent extends CommunityEvent {}

final class SortByNewestCommentAscEvent extends CommunityEvent {}

final class SortByLikedCommentDescEvent extends CommunityEvent {}

final class SortByLikedCommentAscEvent extends CommunityEvent {}
