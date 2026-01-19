// lib/chapter15/main_15.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart'; // <-- IMPOR PROVIDER

import 'config.dart';
import 'book.dart';
import 'booktile.dart';
import 'book_details_page.dart';
import 'page_not_found.dart';
import 'theme_manager.dart'; // <-- IMPOR MANAJER TEMA
import 'themes.dart'; // <-- IMPOR DATA TEMA

// Ubah main() untuk menggunakan Provider
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeManager(), // Buat instance ThemeManager
      child: const BooksApp(),
    ),
  );
}

class BooksApp extends StatelessWidget {
  const BooksApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Gunakan Consumer untuk mendapatkan tema saat ini dari ThemeManager
    return Consumer<ThemeManager>(
      builder: (context, themeManager, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          // Terapkan tema yang aktif
          theme: themeManager.themeType == ThemeType.light ? lightTheme : darkTheme,
          home: const BooksListing(),
        );
      },
    );
  }
}

// ... (Fungsi makeHttpCall() tetap sama, tidak perlu diubah) ...
Future<List<BookModel>> makeHttpCall() async {
  const query = "python+coding";
  final apiKey = AppConfig.googleBooksApiKey;
  final apiEndpoint =
      "https://www.googleapis.com/books/v1/volumes?key=$apiKey&q=$query";

  try {
    final http.Response response = await http.get(Uri.parse(apiEndpoint));

    if (response.statusCode == 200) {
      final jsonObject = json.decode(response.body);
      if (jsonObject['items'] != null && jsonObject['items'] is List) {
        final List<dynamic> list = jsonObject['items'];
        return list.map((item) => BookModel.fromJson(item)).toList();
      }
    }
  } catch (e) {
    debugPrint("An error occurred: $e");
  }
  return [];
}


class BooksListing extends StatefulWidget {
  const BooksListing({super.key});

  @override
  State<BooksListing> createState() => _BooksListingState();
}

class _BooksListingState extends State<BooksListing> {
  List<BookModel> _books = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchBooks();
  }

  Future<void> _fetchBooks() async {
    final booksData = await makeHttpCall();
    if (mounted) {
      setState(() {
        _books = booksData;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Dapatkan instance ThemeManager dari Provider
    final themeManager = Provider.of<ThemeManager>(context);

    return Scaffold(
      appBar: AppBar(
        // Judul AppBar tidak perlu di-style di sini karena sudah diatur di `themes.dart`
        title: const Text("Books Listing"),
        actions: [
          // TOMBOL TOGGLE TEMA (BAB 10)
          IconButton(
            icon: Icon(
              themeManager.themeType == ThemeType.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
            onPressed: () {
              // Panggil fungsi untuk mengganti tema (tanpa listen)
              Provider.of<ThemeManager>(context, listen: false).switchTheme();
            },
          ),
        ],
        // Properti lain seperti backgroundColor, elevation, dll, diambil dari tema
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: _books.length,
        itemBuilder: (context, index) {
          final book = _books[index];
          // GestureDetector dan BookTile tetap sama
          return GestureDetector(
            onTap: () {
              final vi = book.volumeInfo;
              if (vi != null &&
                  (vi.authors != null && vi.authors!.isNotEmpty) &&
                  (vi.description != null && vi.description!.isNotEmpty)) {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => BookDetailsPage(book: book),
                  ),
                );
              } else {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const PageNotFound(),
                  ),
                );
              }
            },
            child: BookTile(bookModelObj: book),
          );
        },
      ),
    );
  }
}
