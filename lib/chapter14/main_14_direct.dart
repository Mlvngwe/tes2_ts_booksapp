//importing the Dart package
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../config.dart';
import 'book.dart';
import 'book_details_page.dart';
import 'booktile.dart';

/// Chapter14: Navigation & Routing
///
//Uncomment the line below to run from this file
// void main() => runApp(BooksApp());

//Showing book listing in ListView
class BooksApp extends StatelessWidget {
  const BooksApp({super.key});

  @override
  Widget build(BuildContext context) {
    //Using Direct Navigation (un-named routing)
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BooksListing(),
    );
  }
}

//Making HTTP request
//Function to make REST API call
Future<List<BookModel>> makeHttpCall() async {
  //API Key: To be replaced with your key
  final apiKey = AppConfig.googleBooksApiKey;
  final apiEndpoint =
      "https://www.googleapis.com/books/v1/volumes?key=$apiKey&q=python+coding";
  final http.Response response = await http
      .get(Uri.parse(apiEndpoint), headers: {'Accept': 'application/json'});

  //Parsing API's HttpResponse to JSON format
  //Converting string response body to JSON representation
  final jsonObject = json.decode(response.body);

  var list = jsonObject['items'] as List;
  //return the list of Book objects
  return list.map((e) => BookModel.fromJson(e)).toList();
}

class BooksListing extends StatefulWidget {
  const BooksListing({super.key});

  @override
  BooksListingState createState() => BooksListingState();
}

class BooksListingState extends State<BooksListing> {
  List<BookModel>? booksListing;
  fetchBooks() async {
    var response = await makeHttpCall();

    setState(() {
      booksListing = response;
    });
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
        title: Text("Books Listing"),
      ),
      body: ListView.builder(
        // itemCount: booksListing == null ? 0 : booksListing.length,
        itemCount: booksListing?.length ?? 0,
        // Baris 2 & 3: Menggunakan operator Bang (Tanda Seru: !)
        // Tanda Seru (!) memberitahu Dart bahwa "Saya yakin booksListing
        // tidak akan null pada saat kode ini dijalankan."
        // Keyakinan ini didukung oleh pengecekan 'itemCount' di atas yang bernilai 0
        // jika booksListing null, sehingga itemBuilder tidak akan pernah dipanggil.
        itemBuilder: (context, index) {
          //Passing bookModelObj to BookTile widget
          return GestureDetector(
              child: BookTile(bookModelObj: booksListing![index]),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => BookDetailsPage(
                    book: booksListing![index],
                  ),
                ),
              ));
        },
      ),
    );
  }
}
