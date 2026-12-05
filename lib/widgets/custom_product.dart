import 'package:flutter/material.dart';
import 'package:fourth_ecomerce/models/product_model.dart';
import 'package:fourth_ecomerce/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class CustomProduct extends StatelessWidget {
  const CustomProduct({super.key, required this.model});
  final ProductModel model;

  @override
  Widget build(BuildContext context) {
    final objectProvider = context.read<CartProvider>();
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: .circular(30)),
      child: Column(
        crossAxisAlignment: .center,
        children: [
          Image.network(
            width: 300,
            height: 300,
            model.image,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.broken_image),
          ),
          SizedBox(height: 10),
          Text(
            model.name,
            style: TextStyle(fontWeight: .bold, color: Colors.black),
          ),
          SizedBox(height: 7),
          Text(
            model.description,
            style: TextStyle(fontWeight: .w500, color: Colors.grey),
          ),
          SizedBox(height: 50),
          Row(
            mainAxisSize: .min,
            crossAxisAlignment: .center,
            children: [
              Text(
                "\$${model.price}",
                style: TextStyle(fontWeight: .bold, color: Colors.blue),
              ),
              SizedBox(width: 7),
              FilledButton.icon(
                onPressed: () async {
                  await objectProvider.addToCart(
                    productId: model.id,
                    quantity: 1,
                  );
                },
                label: Text(
                  "AddToCart",
                  style: TextStyle(fontWeight: .bold, color: Colors.white),
                ),
                icon: Icon(Icons.add_shopping_cart),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
