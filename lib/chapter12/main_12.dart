import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../config.dart';

// Making HTTP request
Future<String> makeHttpCall() async {
  final apiKey = AppConfig.googleBooksApiKey;
  final apiEndpoint =
      "https://www.googleapis.com/books/v1/volumes?key=$apiKey&q=python+coding";
  final http.Response response = await http
      .get(Uri.parse(apiEndpoint), headers: {'Accept': 'application/json'});

  // SOLUSI: Ganti print() menjadi debugPrint() untuk menghilangkan warning avoid_print
  // response.toString() akan memberikan info lebih berguna dibanding print(response) saja.
  debugPrint(response.toString()); 
  
  return response.body;
}

class BooksApp extends StatelessWidget {
  const BooksApp({super.key}); // Tambahkan const dan super.key

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BooksListing(),
    );
  }
}

class BooksListing extends StatefulWidget {
  const BooksListing({super.key}); // Tambahkan const dan super.key

  @override
  State<BooksListing> createState() => _BooksListingState(); // Solusi private type warning
}

class _BooksListingState extends State<BooksListing> {
  String? booksResponse;

  // Method to fetch books asynchronously
  Future<void> fetchBooks() async { // Tambahkan Future<void> agar lebih jelas
    var response = await makeHttpCall();

    // Pastikan widget masih ada di tree sebelum setState (best practice)
    if (mounted) {
      setState(() {
        booksResponse = response;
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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0), // Tambahkan sedikit padding biar rapi
          child: booksResponse != null
              ? Text("Google Books API response\n $booksResponse")
              : const Center(child: CircularProgressIndicator()), // Ganti teks dengan loading spinner
        ),
      ),
    );
  }
}