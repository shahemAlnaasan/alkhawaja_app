part of 'home_bloc.dart';

sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class GetPricesEvent extends HomeEvent {}

class GetNewsEvent extends HomeEvent {}

class GetInfoEvent extends HomeEvent {}
