part of 'home_bloc.dart';

abstract class HomeEvent {}

class FetchHomeData extends HomeEvent {}

class FilterTransactions extends HomeEvent {
  final String month;
  final String year;

  FilterTransactions({required this.month, required this.year});
}
