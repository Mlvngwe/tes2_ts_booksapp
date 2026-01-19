// lib/chapter15/page_not_found.dart (REVISED)

import 'package:flutter/material.dart';

class PageNotFound extends StatelessWidget {
  // Tambahkan constructor const
  const PageNotFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // PERBAIKAN: Sesuaikan AppBar dengan tema
        title: const Text("Page Not Found"
        //   style: TextStyle(color: Colors.black87),
        ),
        centerTitle: true,
      //   backgroundColor: const Color(0xFFEDE7F6),
      //   elevation: 0,
      //   iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: const Center(
        child: Text(
          "Sorry, the details for this book are not available.",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
