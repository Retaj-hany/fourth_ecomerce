import 'package:flutter/material.dart';
import 'package:fourth_ecomerce/providers/auth_provider.dart';
import 'package:fourth_ecomerce/screens/home_Screen.dart';
import 'package:fourth_ecomerce/widgets/custom_textfields.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final objectProvider = context.read<AuthProvider>();
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Form(
            key: formkey,
            child: Column(
              crossAxisAlignment: .center,
              mainAxisAlignment: .center,
              children: [
                SizedBox(height: 30),
                Icon(
                  Icons.person_add_alt_outlined,
                  size: 50,
                  color: const Color.fromARGB(255, 237, 141, 173),
                ),
                SizedBox(height: 7),
                Text(
                  "Login",
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 35,
                    color: Colors.deepPurple,
                  ),
                ),
                SizedBox(height: 20),

                CustomTextfields(
                  controller: email,
                  prefixIcon: Icons.email_outlined,
                  text: "Email",
                ),
                SizedBox(height: 3),

                CustomTextfields(
                  controller: password,
                  prefixIcon: Icons.lock_outline,
                  text: "Password",
                ),
                SizedBox(height: 19),
                ElevatedButton(
                  onPressed: () async {
                    if (formkey.currentState!.validate()) {
                      bool success = await objectProvider.Login(
                        email: email.text,
                        password: password.text,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Center(
                            child: Text(
                              "${objectProvider.model?.message ?? ""}",
                            ),
                          ),
                          backgroundColor: success ? Colors.green : Colors.red,
                        ),
                      );
                      if (success) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HomeScreen()),
                        );
                      }
                    }
                  },
                  child: Text("Login"),
                ),
                Row(
                  crossAxisAlignment: .center,
                  mainAxisAlignment: .center,
                  children: [
                    Text("Don't have an account?"),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontWeight: .bold,
                          color: const Color.fromARGB(133, 174, 2, 204),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
