import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// PERBAIKAN #1: Impor file-file yang dibutuhkan
import '../config.dart'; // Untuk API Key
import 'book.dart'; // Model data buku
import 'booktile.dart'; // Widget untuk menampilkan satu buku
import 'book_details_page.dart'; // Halaman detail buku
import 'page_not_found.dart';

// Uncomment the line below to run from this file
// void main() => runApp(const BooksApp());

class BooksApp extends StatelessWidget {
  // PERBAIKAN #2: Gunakan constructor `const` untuk performa lebih baik
  const BooksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BooksListing(),
    );
  }
}

// PERBAIKAN #3: Tambahkan fungsi untuk membuat panggilan HTTP
// Mengembalikan Future<List<BookModel>> untuk tipe data yang aman.
Future<List<BookModel>> makeHttpCall() async {
  // Ganti "python+coding" dengan query yang Anda inginkan
  const query = "python+coding";
  final apiKey = AppConfig.googleBooksApiKey;
  final apiEndpoint =
      "https://www.googleapis.com/books/v1/volumes?key=$apiKey&q=$query";

  try {
    final http.Response response = await http.get(Uri.parse(apiEndpoint));

    if (response.statusCode == 200) {
      final jsonObject = json.decode(response.body);

      // Pastikan 'items' ada dan merupakan sebuah List
      if (jsonObject['items'] != null && jsonObject['items'] is List) {
        final List<dynamic> list = jsonObject['items'];

        // Ubah setiap item JSON menjadi objek BookModel.
        // `toList()` akan membuat List baru dari hasil map.
        return list.map((item) => BookModel.fromJson(item)).toList();
      }
    }
  } catch (e) {
    // Jika ada error jaringan atau parsing, cetak errornya.
    // Anda bisa menampilkan pesan error ke pengguna di sini.
    debugPrint("An error occurred: $e");
  }

  // Kembalikan list kosong jika terjadi error atau tidak ada data
  return [];
}

class BooksListing extends StatefulWidget {
  const BooksListing({super.key});

  @override
  State<BooksListing> createState() => _BooksListingState();
}

// PERBAIKAN #4: Lengkapi State untuk mengambil dan menampilkan data
class _BooksListingState extends State<BooksListing> {
  // Gunakan tipe data yang spesifik, bukan `dynamic` atau `var`.
  List<BookModel> _books = [];
  bool _isLoading = true; // State untuk menunjukkan status loading

  @override
  void initState() {
    super.initState();
    _fetchBooks(); // Panggil fungsi untuk mengambil data saat widget pertama kali dibuat
  }

  // Fungsi untuk mengambil data dan memperbarui state
  Future<void> _fetchBooks() async {
    final booksData = await makeHttpCall();
    setState(() {
      _books = booksData;
      _isLoading = false; // Hentikan loading setelah data diterima
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // PERBAIKAN: Pusatkan judul dan ubah warna
        title: const Text(
          "Books Listing",
          style: TextStyle(color: Colors.black87), // Ubah warna teks agar terbaca
        ),
        // centerTitle: true,
        backgroundColor: const Color(0xFFEDE7F6), // Warna ungu/lilac
        elevation: 0, // Hilangkan bayangan agar terlihat datar
        iconTheme: const IconThemeData(color: Colors.black87), // Ubah warna ikon (jika ada)
      ),
      // PERBAIKAN #5: Tampilkan indikator loading atau daftar buku
      body: _isLoading
          ? const Center(
        child:
        CircularProgressIndicator(), // Tampilkan loading spinner saat data diambil
      )
          : ListView.builder(
        itemCount: _books.length,
        itemBuilder: (context, index) {
          final book = _books[index];
          return GestureDetector(
            onTap: () {
              // PERBAIKAN: Kondisi navigasi dibuat lebih ketat
              final vi = book.volumeInfo; // Buat variabel singkat untuk volumeInfo

              // Sebuah buku dianggap VALID jika volumeInfo ada, DAN
              // punya penulis DAN punya deskripsi.
              if (vi != null &&
                  (vi.authors != null && vi.authors!.isNotEmpty) &&
                  (vi.description != null && vi.description!.isNotEmpty)) {

                // JIKA DATA VALID: Arahkan ke halaman detail
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => BookDetailsPage(book: book),
                  ),
                );
              } else {
                // JIKA DATA TIDAK VALID (salah satu kondisi di atas gagal): Arahkan ke PageNotFound
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const PageNotFound(),
                  ),
                );
              }
            },
            child: BookTile(
                bookModelObj:
                book), // Gunakan BookTile untuk menampilkan data
          );
        },
      ),
    );
  }
}
