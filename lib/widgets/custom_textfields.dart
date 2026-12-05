import 'package:flutter/material.dart';

class CustomTextfields extends StatelessWidget {
  const CustomTextfields({
    super.key,
    required this.controller,
    required this.prefixIcon,
    required this.text,
  });
  final TextEditingController controller;
  final IconData prefixIcon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 75,
      child: TextFormField(
        controller: controller,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please fill $text";
          } else if (text == "Password" && value.length < 8) {
            return "Password at least 8 characters";
          } else if (text == "Email" && !value.contains("@gmail.com")) {
            return "Enter valid Email";
          }
        },
        decoration: InputDecoration(
          prefixIcon: Icon(prefixIcon),
          border: OutlineInputBorder(borderRadius: .circular(30)),
          prefixIconColor: const Color.fromARGB(255, 247, 142, 177),
          labelText: text,
        ),
      ),
    );
  }
}
