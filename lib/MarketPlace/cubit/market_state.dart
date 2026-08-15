import 'package:marketplace/MarketPlace/model/market_model.dart';

abstract class MarketState {}

class MarketLoadingState extends MarketState {}

class MarketErrorState extends MarketState {
  String error;

  MarketErrorState ({required this.error});
}

class MarketSuccessState extends MarketState {
  List<Product> data; 

  MarketSuccessState ({required this.data});
}