import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget commonTextField({
  required String label,
  required IconData icon,
  required TextInputType type,
  required TextEditingController controller,
  required String requiredMsg,  bool obscureText=false,
}) {
  return TextFormField(
    controller: controller,
    keyboardType: type,
    autovalidateMode: AutovalidateMode.onUserInteraction,
    validator: (value) => value == null || value.isEmpty ? requiredMsg : null,
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),

      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.blue, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.red),
      ),
    ),
  );
}
