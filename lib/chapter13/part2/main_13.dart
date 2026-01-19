//importing the Dart package
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../config.dart';
import 'bookmodel.dart';
import 'booktile.dart';

/// Chapter13: Data Modeling
///
//Uncomment the line below to run from this file
// void main() => runApp(BooksApp());

//Showing book listing in ListView
class BooksApp extends StatelessWidget {
  const BooksApp({super.key});

  @override
  Widget build(BuildContext context) {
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
  List<BookModel> ?booksListing;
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
      body: booksListing == null
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: booksListing!.length,
        itemBuilder: (context, index) {
          return BookTile(bookModelObj: booksListing![index]);
        },
      ),
    );
  }
}
