import 'package:flutter/material.dart';

import 'book.dart';

class BookDetailsPage extends StatelessWidget {
  final BookModel? book;
  const BookDetailsPage({super.key, required this.book});
  @override
  Widget build(BuildContext context) {
    // 1. Pengecekan Awal: Tentukan apakah objek 'book' itu sendiri null
    if (book == null) {
      // Jika book null (seperti jika gagal dimuat atau error routing),
      // tampilkan pesan error yang ramah pengguna.
      return Scaffold(
        appBar: AppBar(title: const Text('Detail Buku')),
        body: const Center(
          child: Text(
            'Buku tidak ditemukan atau data hilang.',
            style: TextStyle(fontSize: 18, color: Colors.red),
          ),
        ),
      );
    }

    // 2. Ambil Data dengan Pengecekan Null Bertahap
    // Jika book tidak null, kita fokus pada properti di dalamnya.
    // Gunakan operator ?. untuk mengakses properti volumeInfo dan ?. untuk properti title
    final title = book!.volumeInfo?.title ?? 'Judul Tidak Tersedia';
    final description = book!.volumeInfo?.description ?? 'Deskripsi tidak tersedia untuk buku ini.';

    // Asumsi: Anda memiliki properti imageUrl di dalam BookModel. Jika tidak,
    // sesuaikan dengan cara Anda mendapatkan URL gambar.
    final imageUrl = book!.volumeInfo?.imageLinks?.thumbnail ??
        'https://placehold.co/150x220/e0e0e0/333333?text=No+Cover';

    return Scaffold(
      appBar: AppBar(
        title: Text(title), // Menggunakan variabel 'title' yang sudah dicek null
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    imageUrl,
                    height: 220,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const SizedBox(
                      height: 220,
                      child: Center(child: Icon(Icons.broken_image, size: 50)),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Deskripsi:',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const Divider(),
            const SizedBox(height: 8),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}
