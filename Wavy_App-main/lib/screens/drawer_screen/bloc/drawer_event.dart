part of 'drawer_bloc.dart';

@immutable
sealed class DrawerEvent {}


final class SelectedIndexEvent extends DrawerEvent{
  final int index;
  SelectedIndexEvent({required this.index});
}