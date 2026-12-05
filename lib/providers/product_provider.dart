import 'package:flutter/material.dart';
import 'package:fourth_ecomerce/models/product_model.dart';
import 'package:fourth_ecomerce/services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  Products? model;
  Future<void> getProducts() async {
    model = await ProductService.getProducts();
    notifyListeners();
  }
}
