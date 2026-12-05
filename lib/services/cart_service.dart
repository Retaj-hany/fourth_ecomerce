import 'package:dio/dio.dart';
import 'package:fourth_ecomerce/models/cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static Dio dio = Dio();
  static Future<Carts> getCarts() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = await prefs.getString("token");
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return Carts.fromjson(response.data);
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }

  static Future<void> addToCart({
    required int productId,
    required int quantity,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = await prefs.getString("token");
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
        data: {"productId": productId, "quantity": quantity},
      );
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }

  static Future<void> updateCart({
    required int cartId,
    required int quantity,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = await prefs.getString("token");
      Response response = await dio.put(
        "https://e-shoppingapi.runasp.net/api/Cart/$cartId",
        options: Options(headers: {"Authorization": "Bearer $token"}),
        data: {"quantity": quantity, "cartId": cartId},
      );
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }

  static Future<void> deletCart({required int cartId}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = await prefs.getString("token");
      Response response = await dio.delete(
        "https://e-shoppingapi.runasp.net/api/Cart/$cartId",
        options: Options(headers: {"Authorization": "Bearer $token"}),
        data: {"cartId": cartId},
      );
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }
}
