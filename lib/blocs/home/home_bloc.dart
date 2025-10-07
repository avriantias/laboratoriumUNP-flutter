import 'package:bloc/bloc.dart';
import 'package:laboratorium/models/home_model.dart';
import 'package:laboratorium/services/home_service.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeService homeService;
  List<Transaction> _allTransactions = [];

  HomeBloc(this.homeService) : super(HomeInitial()) {
    on<FetchHomeData>(_onFetchHomeData);
    on<FilterTransactions>(_onFilterTransactions);
  }

  Future<void> _onFetchHomeData(
      FetchHomeData event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final homeData = await homeService.fetchHomeData();
      _allTransactions = homeData.transactions;
      emit(HomeLoaded(homeData, filteredTransactions: _allTransactions));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  void _onFilterTransactions(
      FilterTransactions event, Emitter<HomeState> emit) {
    if (state is HomeLoaded) {
      final currentState = state as HomeLoaded;
      final filtered = _filterTransactions(event.month, event.year);
      emit(currentState.copyWith(filteredTransactions: filtered));
    }
  }

  List<Transaction> _filterTransactions(String month, String year) {
    if (month == "Semua Bulan" && year == "Semua Tahun") {
      return _allTransactions;
    }

    return _allTransactions.where((transaction) {
      DateTime transactionDate = transaction.createdAt;
      bool matchMonth =
          month == "Semua Bulan" || transactionDate.month.toString() == month;
      bool matchYear =
          year == "Semua Tahun" || transactionDate.year.toString() == year;
      return matchMonth && matchYear;
    }).toList();
  }
}
