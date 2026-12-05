import 'package:flutter/material.dart';
import 'package:fourth_ecomerce/providers/cart_provider.dart';
import 'package:fourth_ecomerce/widgets/custom_cart.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Your Cart",
          style: TextStyle(
            fontWeight: .bold,
            fontSize: 35,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Consumer<CartProvider>(
        builder: (context, value, child) {
          final data = value.model?.carts;
          if (data == null) {
            value.getCarts();
            return Center(child: CircularProgressIndicator());
          } else {
            return Expanded(
              child: ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) => CustomCart(model: data[index]),
              ),
            );
          }
        },
      ),
    );
  }
}
