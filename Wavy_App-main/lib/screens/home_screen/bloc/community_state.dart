part of 'community_bloc.dart';

@immutable
sealed class CommunityState {}

final class CommunityInitial extends CommunityState {}


final class LoadingState extends CommunityState {}

final class SuccessState extends CommunityState {}

final class ErrorState extends CommunityState {
  final String msg;
  ErrorState({required this.msg});
}