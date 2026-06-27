import 'package:flutter/material.dart';

class TombolPesan extends StatelessWidget {
  // 1. Deklarasikan variabel untuk menampung fungsi onPressed
  final VoidCallback onPressed;

  // 2. Perbaiki constructor untuk menyimpan onPressed ke variabel
  const TombolPesan({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30, // Sedikit memperbesar tinggi tombol
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
        // 3. Gunakan fungsi onPressed yang sudah disimpan
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red[700],
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: const Text(
          "Pesan",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ),
    );
  }
}
