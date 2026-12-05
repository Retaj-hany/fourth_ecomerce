import 'package:dio/io.dart';
import 'package:flutter/material.dart';
import 'package:fourth_ecomerce/providers/product_provider.dart';
import 'package:fourth_ecomerce/providers/profile_provider.dart';
import 'package:fourth_ecomerce/screens/cart_screen.dart';
import 'package:fourth_ecomerce/screens/profile_screen.dart';
import 'package:fourth_ecomerce/widgets/custom_product.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
//ety
  @override
  Widget build(BuildContext context) {
    final objectProvider = context.read<ProfileProvider>();
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartScreen()),
              );
            },
            icon: Icon(
              Icons.shopping_cart_outlined,
              size: 30,
              color: Colors.white,
            ),
          ),
          IconButton(
            onPressed: () {
              objectProvider.user = null;
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfileScreen()),
              );
            },
            icon: Icon(Icons.person_rounded, size: 30, color: Colors.white),
          ),
        ],
        centerTitle: true,
        title: Text(
          "Shopping",
          style: TextStyle(
            fontWeight: .bold,
            fontSize: 35,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Consumer<ProductProvider>(
        builder: (context, value, child) {
          final data = value.model?.product;
          if (data == null) {
            value.getProducts();
            return Center(child: CircularProgressIndicator());
          } else {
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemCount: data.length,
              itemBuilder: (context, index) =>
                  CustomProduct(model: data[index]),
            );
          }
        },
      ),
    );
  }
}
