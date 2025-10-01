import 'package:flutter/material.dart';

class DefaultTextfield extends StatelessWidget {
  final String label;
  final IconData icon;
  final Function(String text) onChanged;
  final bool obscureText;
  final String? errorText;
  final FocusNode? focusNode;

  DefaultTextfield({
    required this.label,
    required this.icon,
    required this.onChanged,
    this.obscureText = false,
    this.errorText,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      focusNode: focusNode,
      obscureText: obscureText,
      onChanged: (text) {
        onChanged(text);
      },
      decoration: InputDecoration(
        label: Text(
          label,
          style: TextStyle(color: Colors.white),
        ),
        prefixIcon: Icon(icon, color: Colors.white),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        errorText: errorText,
        errorStyle: TextStyle(color: Colors.amberAccent),
      ),
      style: TextStyle(
        color: Colors.white
      ),
    );
  }
}