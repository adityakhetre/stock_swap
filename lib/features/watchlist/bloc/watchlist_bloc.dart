import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/stock_model.dart';
import 'watchlist_event.dart';
import 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc() : super(WatchlistState(stocks: [])) {
    on<LoadWatchlist>(_load);
    on<ReorderWatchlist>(_reorder);
    on<DeleteStock>(_delete);
  }

  void _load(LoadWatchlist event, Emitter<WatchlistState> emit) {
    final data = [
      Stock(symbol: "RELIANCE", exchange: "NSE | EQ", price: 1374.10, change: -4.40, percentChange: -0.32),
      Stock(symbol: "HDFCBANK", exchange: "NSE | EQ", price: 966.95, change: 0.95, percentChange: 0.10),
      Stock(symbol: "ASIANPAINT", exchange: "NSE | EQ", price: 2537.40, change: 6.60, percentChange: 0.26),
      Stock(symbol: "NIFTY IT", exchange: "IDX", price: 35184.30, change: 873.86, percentChange: 2.55),
      Stock(symbol: "RELIANCE SEP 1880 CE", exchange: "NSE | Monthly", price: 0.00, change: 0.00, percentChange: 0.00),
      Stock(symbol: "RELIANCE SEP 1370 PE", exchange: "NSE | Monthly", price: 19.20, change: 1.00, percentChange: 5.49),
      Stock(symbol: "MRF", exchange: "NSE | EQ", price: 147625.00, change: 550.00, percentChange: 0.37),
      Stock(symbol: "MRF", exchange: "BSE | EQ", price: 147439.45, change: 463.80, percentChange: 0.32),
    ];

    emit(state.copyWith(stocks: data));
  }

  void _reorder(ReorderWatchlist event, Emitter<WatchlistState> emit) {
    final list = List<Stock>.from(state.stocks);

    int newIndex = event.newIndex;
    if (event.oldIndex < newIndex) newIndex--;

    final item = list.removeAt(event.oldIndex);
    list.insert(newIndex, item);

    emit(state.copyWith(stocks: list));
  }

  void _delete(DeleteStock event, Emitter<WatchlistState> emit) {
    final list = List<Stock>.from(state.stocks);
    list.removeAt(event.index);
    emit(state.copyWith(stocks: list));
  }
}