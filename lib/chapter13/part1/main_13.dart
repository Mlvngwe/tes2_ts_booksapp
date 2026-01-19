// revised
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../config.dart';
import 'booktile.dart';

class BooksApp extends StatelessWidget {
  const BooksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp( // Tambahkan const agar lebih efisien
      debugShowCheckedModeBanner: false,
      home: BooksListing(),
    );
  }
}

Future<dynamic> makeHttpCall() async {
  final apiKey = AppConfig.googleBooksApiKey;
  final apiEndpoint =
      "https://www.googleapis.com/books/v1/volumes?key=$apiKey&q=python+coding";
  final http.Response response = await http
      .get(Uri.parse(apiEndpoint), headers: {'Accept': 'application/json'});

  final jsonObject = json.decode(response.body);

  // Sudah menggunakan debugPrint (Warning avoid_print hilang)
  debugPrint(jsonObject.toString());
  return jsonObject;
}

class BooksListing extends StatefulWidget {
  const BooksListing({super.key});

  @override
  BooksListingState createState() => BooksListingState();
}

class BooksListingState extends State<BooksListing> {
  // PERBAIKAN DI SINI:
  // Ganti 'var booksListing;' menjadi 'List? booksListing;'
  // Ini menghilangkan warning 'prefer_typing_uninitialized_variables'
  List? booksListing;

  fetchBooks() async {
    var response = await makeHttpCall();

    if (mounted) { // Tambahkan pengecekan mounted agar tidak error saat pindah halaman
      setState(() {
        booksListing = response["items"];
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Books Listing"),
      ),
      // TIPS: Berikan loading indicator jika data masih null
      body: booksListing == null 
          ? const Center(child: CircularProgressIndicator()) 
          : ListView.builder(
              itemCount: booksListing!.length,
              itemBuilder: (context, index) {
                return BookTile(book: booksListing![index]);
              },
            ),
    );
  }
}