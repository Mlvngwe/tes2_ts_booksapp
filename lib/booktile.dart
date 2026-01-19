// lib/chapter15/booktile.dart (REVISED)

import 'package:flutter/material.dart';
import 'book.dart';

class BookTile extends StatelessWidget {
  final BookModel bookModelObj;

  const BookTile({super.key, required this.bookModelObj});

  @override
  Widget build(BuildContext context) {
    final volumeInfo = bookModelObj.volumeInfo;
    if (volumeInfo == null) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Text('Book data is unavailable.'),
        ),
      );
    }

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      elevation: 5,
      margin: const EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [ // MainAxisAlignment dihapus agar bisa pakai Expanded
            Expanded( // Gunakan Expanded agar teks mengisi ruang
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    volumeInfo.title ?? 'No Title',
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  if (volumeInfo.authors != null &&
                      volumeInfo.authors!.isNotEmpty)
                    Text(
                      'Author(s): ${volumeInfo.authors!.join(", ")}',
                      style: const TextStyle(fontSize: 14),
                      overflow: TextOverflow.ellipsis, // Mencegah teks terlalu panjang
                      maxLines: 2,
                    )
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (volumeInfo.imageLinks?.thumbnail != null)
            // PERBAIKAN PADA IMAGE.NETWORK DAN CONTAINER
              Image.network(
                volumeInfo.imageLinks!.thumbnail!.replaceFirst('http://', 'https://'),
                fit: BoxFit.contain, // <-- GANTI MENJADI 'CONTAIN'
                width: 120,  // <-- PERBESAR LAGI
                height: 160, // <-- PERBESAR LAGI
                frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                  if (wasSynchronouslyLoaded) return child;
                  return AnimatedOpacity(
                    opacity: frame == null ? 0 : 1,
                    duration: const Duration(seconds: 1),
                    curve: Curves.easeOut,
                    child: child,
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 120,  // <-- SESUAIKAN UKURAN
                    height: 160, // <-- SESUAIKAN UKURAN
                    color: Colors.grey[200],
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  );
                },
              )
            else // SESUAIKAN UKURAN PLACEHOLDER JUGA
              Container(
                width: 120,  // <-- PERBESAR LAGI
                height: 160, // <-- PERBESAR LAGI
                color: Colors.grey[200],
                child: const Icon(Icons.book, color: Colors.grey),
              ),
          ],
        ),
      ),
    );
  }
}
