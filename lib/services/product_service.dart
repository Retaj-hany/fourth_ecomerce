import 'package:dio/dio.dart';
import 'package:fourth_ecomerce/models/product_model.dart';

class ProductService {
  static Dio dio = Dio();
  static Future<Products> getProducts() async {
    try {
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/products",
      );
      return Products.fromjson(response.data);
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }
}
