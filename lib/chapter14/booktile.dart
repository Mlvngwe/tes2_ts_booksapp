import 'package:flutter/material.dart';

import 'book.dart';

class BookTile extends StatelessWidget {
  final BookModel? bookModelObj;

  const BookTile({super.key, this.bookModelObj});
  @override
  Widget build(BuildContext context) {
    // 1. Cek Data Utama (Guard Clause)
    // Jika bookModelObj atau volumeInfo null, tampilkan widget kosong.
    final volumeInfo = bookModelObj?.volumeInfo;
    if (volumeInfo == null) {
      return const SizedBox.shrink();
    }

    // 2. Ambil Data Teks dengan Fallback (??)
    final String title = volumeInfo.title ?? 'Judul Tidak Tersedia';

    // Pengecekan pada authors (yang merupakan List<String>?)
    final List<String>? authorsList = volumeInfo.authors?.cast<String>();
    final String authors = authorsList?.join(", ") ?? 'Penulis Tidak Diketahui';

    // 3. Ambil Data Gambar dengan Conditional Access (?.)
    final String? thumbnailUrl = volumeInfo.imageLinks?.thumbnail;

    // Tentukan URL gambar final (gunakan placeholder jika null)
    final String imageUrl = thumbnailUrl ??
        'https://placehold.co/100x150/f0f0f0/666666?text=No+Cover';



    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      elevation: 5,
      margin: const EdgeInsets.all(10), // Tambahkan const
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start, // Agar sejajar di atas
          children: [
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  // Menggunakan variabel 'title' yang sudah aman
                  Text(
                    title,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  // Menggunakan variabel 'authors' yang sudah aman
                  Text(
                    'Author(s): $authors',
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 10),

            // Widget Gambar
            ClipRRect(
              borderRadius: BorderRadius.circular(5.0),
              child: Image.network(
                imageUrl, // Menggunakan URL yang sudah dicek null/fallback
                fit: BoxFit.cover,
                width: 100,
                height: 150,
                // Tambahkan errorBuilder untuk penanganan kegagalan loading
                errorBuilder: (context, error, stackTrace) {
                  return Image.network(
                    'https://placehold.co/100x150/e0e0e0/000000?text=Error',
                    width: 100,
                    height: 150,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}