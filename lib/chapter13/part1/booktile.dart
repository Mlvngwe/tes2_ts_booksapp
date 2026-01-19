import 'package:flutter/material.dart';

class BookTile extends StatelessWidget {
  final dynamic book; // Menggunakan dynamic atau Map agar lebih jelas

  const BookTile({super.key, this.book});

  @override
  Widget build(BuildContext context) {
    // Mempermudah akses data
    final info = book['volumeInfo'];
    final title = info['title'] ?? 'No Title';
    final authors = info['authors'] != null ? info['authors'].join(", ") : 'Unknown Author';
    
    // Safety check untuk gambar
    final thumbnail = info['imageLinks'] != null ? info['imageLinks']['thumbnail'] : null;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      elevation: 5,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start, // Agar teks dan gambar rata atas
          children: [
            // Gambar di sebelah kiri (biasanya standar aplikasi buku)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: thumbnail != null
                  ? Image.network(
                      thumbnail,
                      width: 70,
                      height: 100,
                      fit: BoxFit.cover,
                      // Placeholder jika loading atau error
                      errorBuilder: (context, error, stackTrace) => 
                          const Icon(Icons.broken_image, size: 70),
                    )
                  : Container(
                      width: 70, 
                      height: 100, 
                      color: Colors.grey[300], 
                      child: const Icon(Icons.book),
                    ),
            ),
            const SizedBox(width: 12), // Jarak antara gambar dan teks
            
            // Konten Teks
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16, 
                      fontWeight: FontWeight.bold
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis, // Agar teks tidak meluap
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Author(s): $authors',
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}