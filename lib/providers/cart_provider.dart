import 'package:flutter/material.dart';
import 'package:fourth_ecomerce/models/cart_model.dart';
import 'package:fourth_ecomerce/services/cart_service.dart';

class CartProvider extends ChangeNotifier {
  Carts? model;

  Future<void> getCarts() async {
    model = await CartService.getCarts();
    notifyListeners();
  }

  Future<void> addToCart({
    required int productId,
    required int quantity,
  }) async {
     await CartService.addToCart(
      productId: productId,
      quantity: quantity,
    );
    await getCarts();
  }

  Future<void> updateCart({required int cartId, required int quantity}) async {
     await CartService.updateCart(cartId: cartId, quantity: quantity);
    await getCarts();
  }

  Future<void> deleteCart({required int cartId}) async {
     await CartService.deletCart(cartId: cartId);
    await getCarts();
  }
}
