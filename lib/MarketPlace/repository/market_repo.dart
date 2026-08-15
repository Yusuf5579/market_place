import 'package:dio/dio.dart';
import 'package:marketplace/MarketPlace/model/market_model.dart';

class MarketRepo {
  final Dio dio = Dio();
  final String location =
      'https://6a54b8f8e49d9eb2cc550e7f.mockapi.io/products';

  Future<List<Product>> getProducts() async {
    try {
      final response = await dio.get(location);
      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        return (response.data as List).map((e) => Product.fromJson(e)).toList();
      } else {
        throw DioException(requestOptions: response.requestOptions);
      }
    } catch (e) {
      throw "ERROR: ${e.toString()}";
    }
  }
}
