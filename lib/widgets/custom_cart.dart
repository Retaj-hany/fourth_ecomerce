import 'package:flutter/material.dart';
import 'package:fourth_ecomerce/models/cart_model.dart';
import 'package:fourth_ecomerce/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class CustomCart extends StatelessWidget {
  CustomCart({super.key, required this.model});
  CartModel model;

  @override
  Widget build(BuildContext context) {
    final objectProvider = context.read<CartProvider>();
    return Card(
      elevation: 20,
      shape: RoundedRectangleBorder(borderRadius: .circular(30)),
      child: ListTile(
        leading: Image.network(
          model.image,
          errorBuilder: (context, error, stackTrace) =>
              Icon(Icons.broken_image),
        ),
        title: Text(
          model.name,
          style: TextStyle(
            fontWeight: .bold,
            fontSize: 14,
            color: Colors.black,
          ),
        ),

        subtitle: Text(
          "\$${model.price}",
          style: TextStyle(fontWeight: .bold, color: Colors.deepPurple),
        ),

        trailing: Row(
          mainAxisSize: .min,
          children: [
            IconButton(
              onPressed: () async {
                if (model.quantity > 1) {
                  await objectProvider.updateCart(
                    cartId: model.id,
                    quantity: model.quantity - 1,
                  );
                  await objectProvider.getCarts();
                }
              },
              icon: Icon(Icons.remove, color: Colors.black),
            ),

            Text("${model.quantity}", style: TextStyle(fontWeight: .bold)),

            IconButton(
              onPressed: () async {
                await objectProvider.updateCart(
                  cartId: model.id,
                  quantity: model.quantity + 1,
                );
                await objectProvider.getCarts();
              },
              icon: Icon(Icons.add, color: Colors.black),
            ),
            SizedBox(width: 4),
            IconButton(
              onPressed: () async {
                await objectProvider.deleteCart(cartId: model.id);
              },
              icon: Icon(Icons.delete, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
