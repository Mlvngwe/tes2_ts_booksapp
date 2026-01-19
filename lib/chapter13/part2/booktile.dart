import 'package:flutter/material.dart';
import 'bookmodel.dart';

class BookTile extends StatelessWidget {
  final BookModel? bookModelObj;

  // PERBAIKAN: Menggunakan super.key (Warning use_super_parameters hilang)
  const BookTile({super.key, required this.bookModelObj});

  @override
  Widget build(BuildContext context) {
    final volume = bookModelObj?.volumeInfo;
    final imageLinks = volume?.imageLinks;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      elevation: 5,
      margin: const EdgeInsets.all(10), // Tambahkan const agar lebih efisien
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // SISI KIRI: JUDUL + PENULIS
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    volume?.title ?? "No Title",
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  
                  // Menampilkan daftar penulis
                  Text(
                    (volume?.authors != null && volume!.authors!.isNotEmpty)
                        ? "Author(s): ${volume.authors!.join(", ")}"
                        : "Unknown Author",
                    style: TextStyle(
                      fontSize: 13, 
                      color: (volume?.authors == null) ? Colors.grey : Colors.black
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 10),

            // SISI KANAN: GAMBAR THUMBNAIL
            ClipRRect( // Tambahkan ClipRRect agar pojok gambar tumpul (lebih cantik)
              borderRadius: BorderRadius.circular(4),
              child: imageLinks?.thumbnail != null
                  ? Image.network(
                      imageLinks!.thumbnail!,
                      width: 60,
                      height: 90,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      width: 60,
                      height: 90,
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.image_not_supported),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}