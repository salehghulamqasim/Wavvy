part of 'drawer_bloc.dart';

@immutable
sealed class DrawerState {}

final class DrawerInitial extends DrawerState {}

final class SelectedIndexState extends DrawerState{
  final int index;
  SelectedIndexState({required this.index});
}