import 'package:flutter/material.dart';

class SearchField extends StatelessWidget {
  final TextEditingController controller;

  const SearchField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.black), // Set text color to black
      decoration: InputDecoration(
        hintText: 'Cari Produk',
        hintStyle: TextStyle(color: Colors.grey[600]), // Optional: style for hint text
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(3),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.zero,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
