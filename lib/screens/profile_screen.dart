import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:fourth_ecomerce/providers/profile_provider.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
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
      body: Consumer<ProfileProvider>(
        builder: (context, value, child) {
          final data = value.user;
          if (data == null) {
            value.getProfile();
            return Center(child: CircularProgressIndicator());
          } else {
            return Center(
              child: Card(
                elevation: 10,
                child: Container(
                  width: 300,
                  height: 300,
                  child: Column(
                    crossAxisAlignment: .center,
                    mainAxisAlignment: .center,
                    children: [
                      Icon(
                        Icons.account_circle,
                        size: 150,
                        color: Colors.black,
                      ),
                      SizedBox(height: 10),
                      Row(
                        crossAxisAlignment: .center,
                        mainAxisAlignment: .center,
                        children: [
                          Icon(Icons.person),
                          SizedBox(width: 4),
                          Text(
                            data.name,
                            style: TextStyle(
                              fontWeight: .bold,
                              color: Colors.indigo,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: .center,
                        mainAxisAlignment: .center,
                        children: [
                          Icon(Icons.email),
                          SizedBox(width: 4),
                          Text(
                            data.email,
                            style: TextStyle(
                              fontWeight: .bold,
                              color: Colors.indigo,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
