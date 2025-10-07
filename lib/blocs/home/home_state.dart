part of 'home_bloc.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final HomeModel homeData;
  final List<Transaction> filteredTransactions;

  HomeLoaded(this.homeData, {required this.filteredTransactions});

  HomeLoaded copyWith({List<Transaction>? filteredTransactions}) {
    return HomeLoaded(
      homeData,
      filteredTransactions: filteredTransactions ?? this.filteredTransactions,
    );
  }
}

class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}
