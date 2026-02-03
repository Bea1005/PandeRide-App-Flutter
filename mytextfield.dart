import'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final String label;
  final IconData icon;
  final TextEditingController controller;


  const MyTextField({
    super.key,
    required this.label,
    required this.icon,
    required this.controller
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
    controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        label: Text(label),
        prefixIcon: Icon(icon),
        prefixIconColor: Theme.of(context).colorScheme.primary
      ),
    );
  }
}

class MyPasswordField extends StatelessWidget {
  final String label;
  final IconData icon;
  final TextEditingController controller;


  const MyPasswordField({
    super.key,
    required this.label,
    required this.icon,
    required this.controller
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: true,
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        label: Text(label),
        prefixIcon: Icon(icon),
        prefixIconColor: Theme.of(context).colorScheme.primary
      ),
    );
  }
}