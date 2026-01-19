// lib/chapter15/book_details_page.dart (REVISED FOR EXPECTED LAYOUT)

import 'package:flutter/material.dart';import 'package:url_launcher/url_launcher.dart';
import 'book.dart';

class BookDetailsPage extends StatelessWidget {
  final BookModel book;
  const BookDetailsPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final volumeInfo = book.volumeInfo;
    final title = volumeInfo?.title ?? 'No Title';

    // Perbaikan: Tambahkan judul ke AppBar
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          // PERBAIKAN: Tambahkan fontSize untuk mengecilkan teks
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 18.0, // <-- TAMBAHKAN BARIS INI
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFEDE7F6), // Warna ungu/lilac
        elevation: 0, // Hilangkan bayangan
        // Ini penting agar tombol kembali (<--) juga berwarna hitam
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      // Gunakan ListView untuk menyusun Card secara vertikal
      body: ListView(
        padding: const EdgeInsets.all(8.0), // Padding untuk seluruh list
        children: <Widget>[
          // Tampilkan widget hanya jika volumeInfo tidak null
          if (volumeInfo != null) ...[
            // Card untuk Informasi Buku
            InformationCard(volumeInfo: volumeInfo),

            // Card untuk Tombol Aksi (Read/Buy)
            ActionsCard(book: book),

            // Card untuk Deskripsi
            DescriptionCard(volumeInfo: volumeInfo),
          ]
          else // Tampilkan pesan jika data tidak ada
            const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Text("Book details are not available."),
              ),
            ),
        ],
      ),
    );
  }
}

// Widget baru: Card untuk informasi
class InformationCard extends StatelessWidget {
  final VolumeInfo volumeInfo;
  const InformationCard({super.key, required this.volumeInfo});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3, // Beri ruang lebih banyak untuk teks
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    volumeInfo.title ?? 'No Title',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  if (volumeInfo.subtitle != null && volumeInfo.subtitle!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      volumeInfo.subtitle!,
                      style: const TextStyle(
                          fontSize: 14, fontStyle: FontStyle.italic),
                    ),
                  ],
                  const SizedBox(height: 8),
                  if (volumeInfo.authors != null && volumeInfo.authors!.isNotEmpty)
                    Text(
                      'Author(s): ${volumeInfo.authors!.join(", ")}',
                      style: const TextStyle(fontSize: 14),
                    ),
                  const SizedBox(height: 8),
                  if (volumeInfo.publisher != null)
                    Text(
                      "Published by: ${volumeInfo.publisher!}",
                      style: const TextStyle(fontSize: 12),
                    ),
                  if (volumeInfo.publishedDate != null)
                    Text(
                      "Published on: ${volumeInfo.publishedDate!}",
                      style: const TextStyle(fontSize: 12),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2, // Beri ruang lebih sedikit untuk gambar
              child: (volumeInfo.imageLinks?.thumbnail != null)
                  ? Image.network(
                volumeInfo.imageLinks!.thumbnail!,
                fit: BoxFit.contain,
                height: 180,
              )
                  : Container(
                height: 180,
                color: Colors.grey[200],
                child: const Icon(Icons.book, size: 50, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget baru: Card untuk tombol aksi
class ActionsCard extends StatelessWidget {
  final BookModel book;
  const ActionsCard({super.key, required this.book});

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url)) {
      // Opsi: tampilkan error jika gagal membuka URL
    }
  }

  @override
  Widget build(BuildContext context) {
    // Cek apakah ada tombol yang bisa ditampilkan
    final bool canRead = book.accessInfo?.webReaderLink != null;
    final bool canBuy = book.saleInfo?.saleability == "FOR_SALE" && book.saleInfo?.buyLink != null;

    if (!canRead && !canBuy) {
      return const SizedBox.shrink(); // Jangan tampilkan card jika tidak ada aksi
    }

    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            if (canRead)
              ElevatedButton(
                child: const Text("Read"),
                onPressed: () => _launchURL(book.accessInfo!.webReaderLink!),
              ),
            if (canBuy)
              ElevatedButton(
                child: const Text("Buy"),
                onPressed: () => _launchURL(book.saleInfo!.buyLink!),
              ),
          ],
        ),
      ),
    );
  }
}

// Widget baru: Card untuk deskripsi
class DescriptionCard extends StatelessWidget {
  final VolumeInfo volumeInfo;
  const DescriptionCard({super.key, required this.volumeInfo});

  @override
  Widget build(BuildContext context) {
    final description = volumeInfo.description;
    if (description == null || description.isEmpty) {
      return const SizedBox.shrink(); // Jangan tampilkan card jika deskripsi kosong
    }

    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(
          description,
          textAlign: TextAlign.justify,
        ),
      ),
    );
  }
}
