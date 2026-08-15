import 'package:bloc/bloc.dart';
import 'package:marketplace/MarketPlace/cubit/market_state.dart';
import 'package:marketplace/MarketPlace/repository/market_repo.dart';

class MarketCubit extends Cubit<MarketState> {
  MarketCubit() : super(MarketLoadingState());

  Future<void> getProducts() async {
    try {
      final product = await MarketRepo().getProducts();
      emit(MarketSuccessState(data: product));
    } catch (e) {
      emit(MarketErrorState(error: e.toString()));
    }
  }
}
